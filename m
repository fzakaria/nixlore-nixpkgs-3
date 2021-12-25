From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Sat, 25 Dec 2021 11:42:42 +0000
Message-ID: <67232.c1001007406@nixpkgs.nixlore.dev>
In-Reply-To: <67232@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-1001007406
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxbrieiev The current instructions I have are:

- Download the latest container tarball here: https://hydra.nixos.org/job/nixos/release-21.11/nixos.containerTarball.x86_64-linux

- Extract it under `/var/lib/$MACHINE_NAME`
- Then:

```bash
cp /var/lib/machines/$MACHINE_NAME/nix/store/*-etc-os-release /var/lib/machines/$MACHINE_NAME/etc/os-release`
mkdir /var/lib/machines/$MACHINE_NAME/sbin
ln -s /init /var/lib/machines/$MACHINE_NAME/sbin/init
chattr -i /var/lib/machines/$MACHINE_NAME/var/empty
```
