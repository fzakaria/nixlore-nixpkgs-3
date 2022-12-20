From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nofail option breaks remounting changed filesystems
Date: Tue, 20 Dec 2022 21:06:17 +0000
Message-ID: <31260.c1360243592@nixpkgs.nixlore.dev>
In-Reply-To: <31260@nixpkgs.nixlore.dev>
References: <31260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31260#issuecomment-1360243592
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale. This also occurs for VMware guests due to unsupported `remount` option. Here's a trivial reproduction if you have `virtualisation.vmware.guest = true`:

```
$ sudo systemctl reload run-vmblock\\x2dfuse.mount; journalctl -u run-vmblock\\x2dfuse.mount --since "-5s"
Job failed. See "journalctl -xe" for details.
Dec 20 15:02:43 my-name systemd[1]: Reloading VMware vmblock fuse mount...
Dec 20 15:02:43 my-name mount[101993]: fuse: unknown option(s): `-o remount'
Dec 20 15:02:43 my-name systemd[1]: run-vmblock\x2dfuse.mount: Mount process exited, code=exited, status=3/NOTIMPLEMENTED
Dec 20 15:02:43 my-name systemd[1]: Reload failed for VMware vmblock fuse mount.
```
