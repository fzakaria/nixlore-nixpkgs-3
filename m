From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container doesn't have restart subcommand
Date: Tue, 06 Sep 2016 10:27:15 +0000
Message-ID: <16753.c244911041@nixpkgs.nixlore.dev>
In-Reply-To: <16753@nixpkgs.nixlore.dev>
References: <16753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16753#issuecomment-244911041
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, because of some quirks, `systemctl restart` isn't same as `stop && start`

```
root@iron-test ~$
# systemctl stop container@pvk

root@iron-test ~$
# systemctl start container@pvk

root@iron-test ~$
# systemctl restart container@pvk
Job for container@pvk.service failed because the control process exited with error code.
See "systemctl status container@pvk.service" and "journalctl -xe" for details.
```

```
Sep 06 10:23:03 iron-test container pvk[28672]: Sending SIGTERM to remaining processes...
Sep 06 10:23:03 iron-test container pvk[28672]: Sending SIGKILL to remaining processes...
Sep 06 10:23:03 iron-test container pvk[28672]: Powering off.
Sep 06 10:23:03 iron-test container pvk[28672]: Container pvk has been shut down.
Sep 06 10:23:03 iron-test systemd[1]: Stopped Container 'pvk'.
Sep 06 10:23:03 iron-test systemd[1]: Starting Container 'pvk'...
Sep 06 10:23:03 iron-test container pvk[29093]: Spawning container pvk on /var/lib/containers/pvk.
Sep 06 10:23:03 iron-test container pvk[29093]: Press ^] three times within 1s to kill container.
Sep 06 10:23:03 iron-test container pvk[29093]: /etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.
Sep 06 10:23:03 iron-test container pvk[29093]: Failed to register machine: Machine 'pvk' already exists
Sep 06 10:23:03 iron-test systemd[1]: container@pvk.service: Main process exited, code=exited, status=1/FAILURE
Sep 06 10:23:03 iron-test container pvk[29107]: cat: /run/containers/pvk.pid: No such file or directory
Sep 06 10:23:03 iron-test systemd[1]: container@pvk.service: Control process exited, code=exited status=1
Sep 06 10:23:03 iron-test systemd[1]: Failed to start Container 'pvk'.
Sep 06 10:23:03 iron-test systemd[1]: container@pvk.service: Unit entered failed state.
Sep 06 10:23:03 iron-test systemd[1]: container@pvk.service: Failed with result 'exit-code'.
```

I'm running containers in machine, provisioned via NixOps, if that does matter.
