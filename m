From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The boot.loader.grub.zfsSupport property is ignored
Date: Mon, 07 Dec 2015 18:58:48 +0000
Message-ID: <11533.c162624203@nixpkgs.nixlore.dev>
In-Reply-To: <11533@nixpkgs.nixlore.dev>
References: <11533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11533#issuecomment-162624203
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason to have those different packages is to have the binaries build for you by Hydra, that answers my question why there are three versions of grub in all-packages.nix, but it does not address the issue. Or I must be misunderstanding something about your first comment. And why not `grub2` (with `zfsSupport ? false`) and `grub2_zfs`, instead of `grub_full` and `grub_light`? Should grub.nix not be changed e.g. like this:

```
realGrub = if cfg.version == 1 then pkgs.grub
  else if cfg.zfsSupport then pkgs.grub2_full
  else if cfg.enableTrustedBoot then pkgs.trustedGrub
         else pkgs.grub2_light;
```
