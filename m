From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Sun, 28 Oct 2018 15:52:58 +0000
Message-ID: <49348.c433717401@nixpkgs.nixlore.dev>
In-Reply-To: <49348@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#issuecomment-433717401
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you consider making use of systemd's [`DynamicUser=yes`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) capability?
This would mean:
- no more maintaining a static user through `nixos/modules/misc/ids.nix`
- no more "manually" (as in `preStart`) creating/owning required directories, but having [systemd manage them](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=) for you

By using `DynamicUser=` systemd augments the service's namespace with the required user/group(s) and it will take care of making sure, the permissions to the defined directories are right - additional [mode requirements can be specified as well](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectoryMode=).
Furthermore, using `DynamicUser=` also implies `ProtectSystem=strict` which improves the general security.
