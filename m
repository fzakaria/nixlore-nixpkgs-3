From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS tests: Wait for shell for 10x longer (50m)
Date: Fri, 02 Nov 2018 09:53:30 +0000
Message-ID: <49441.c435327121@nixpkgs.nixlore.dev>
In-Reply-To: <49441@nixpkgs.nixlore.dev>
References: <49441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49441#issuecomment-435327121
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately/thankfully a lot of other changes happened at about the same time to hopefully unblock the channels. Just got the first indication that this is still a problem, and not really a timeout but some other issue: https://hydra.nixos.org/build/83438035/nixlog/19/tail

```
rebuild-switch# [   48.906985] systemd[1]: Reached target Multi-User System.
rebuild-switch# [   48.909455] systemd[1]: Startup finished in 26.106s (kernel) + 22.660s (userspace) = 48.767s.
rebuild-switch# [   52.424136] dhcpcd[663]: eth0: no IPv6 Routers available
rebuild-switch# [  907.531101] systemd[1]: Starting Cleanup of Temporary Directories...
rebuild-switch# [  907.549349] systemd[1]: Started Cleanup of Temporary Directories.
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing rebuild-switch (pid 664)
vde_switch: EOF on stdin, cleaning up and exiting
builder for '/nix/store/g5j6jzxilpqjfhwxv85iphaw18znamas-vm-test-run-installer-btrfsSubvols.drv' failed with exit code 4
```
