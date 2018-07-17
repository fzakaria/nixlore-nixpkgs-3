From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restarting containers is broken
Date: Tue, 17 Jul 2018 08:24:03 +0000
Message-ID: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting containers sometimes fails with this error in the service start script:
`Failed to register machine: Machine 'MACHINE' already exists`


#### Reproduce
```bash
# (as root)
nixos-container create tmp
while systemctl restart container@tmp; do :; done
# Job for container@tmp.service failed because the control process exited with error code.
journalctl -u container@tmp -n 50 | grep -5 'already exists'
```

#### Explanation
Restarting a container (`systemctl restart container@*`) leads to the following sequence of commands and events:
(1) kill container PID (in [ExecStop](https://github.com/NixOS/nixpkgs/blob/095fe5b43def40279a243e663c662b02caac5318/nixos/modules/virtualisation/containers.nix#L649))
(2) the container process exits
(3) the container service gets started again
(4) machinectl terminate container (in [ExecStartPre](https://github.com/NixOS/nixpkgs/blob/095fe5b43def40279a243e663c662b02caac5318/nixos/modules/virtualisation/containers.nix#L153))
(5) systemd-nspawn (in [ExecStart](https://github.com/NixOS/nixpkgs/blob/095fe5b43def40279a243e663c662b02caac5318/nixos/modules/virtualisation/containers.nix#L123))

Depending on the system load or performance, there's a time period of a few milliseconds after (2) where
(4) fails with error `Could not terminate machine: Resource deadlock avoided`
and (5) fails with error `Failed to register machine: Machine 'MACHINE' already exists`.

The error in (4) is ignored by the ExecStartPre script but (5) eventually causes the start process to fail.

Seperating the 'restart' command into 'stop and start' as newly implemented in [nixos-container](https://github.com/peterhoeg/nixpkgs/blob/b95a24fdf1f751c44282f6c38b84b763a85eee19/pkgs/tools/virtualization/nixos-container/nixos-container.pl#L255) (https://github.com/NixOS/nixpkgs/pull/39717) and [discussed here](https://github.com/NixOS/nixpkgs/issues/16753#issuecomment-244911041) makes the error less frequent but doesn't eliminate it.

Unfortunately, we can't just wait-loop in ExecStartPre or ExecStart until systemd has fully processed the termination of the machine, as this causes a deadlock: As long as systemctl is running, machined makes no progress and keeps the old machine around.

A possible workaround is to wait inside the `nixos-container` script, like so (bash):
```bash
systemctl stop container@mycontainer.service

# Retry terminating the container machine until the command succeeds
# or the machine has disappeared. Use `machinectl terminate` like
# in ExecStartPre.
for ((i = 1;; i++)); do
    failed=''
    output=$(machinectl terminate mycontainer 2>&1) || failed=1
    if [[ ! $failed || $output == *no*machine*known ]]; then
        break
    fi
    if ((i == 20)); then
        echo "Failed to stop container."
        exit 1
    fi
    sleep 0.001
done

systemctl start container@mycontainer.service
```

This is no satisfying solution as `systemctl restart` and `stop && start` is still broken for containers.
Is there a better way to fix this?
Should we file a systemd bug?

To aid debugging and experimenting, [here's a script](https://gist.github.com/erikarvstedt/3017979f8eba758967fe7d57a996b4be) that creates a mutable container which allows editing its service definition and start/stop scripts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43652
