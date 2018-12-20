From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/release-combined: adds aarch64-linux as supported
Date: Thu, 20 Dec 2018 15:34:13 +0000
Message-ID: <52534.rc243314789@nixpkgs.nixlore.dev>
In-Reply-To: <52534.rc243311991@nixpkgs.nixlore.dev>
References: <52534@nixpkgs.nixlore.dev> <52534.rc243311991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52534#discussion_r243314789
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -63,24 +65,24 @@ in rec {
>          nixos.tests.chromium.x86_64-linux or []
>          (all nixos.tests.firefox)
>          (all nixos.tests.firewall)
> -        (all nixos.tests.gnome3)
> +        (except ["aarch64-linux"] nixos.tests.gnome3)
>          nixos.tests.installer.zfsroot.x86_64-linux or [] # ZFS is 64bit only

Though this is [already documented here](https://github.com/NixOS/nixpkgs/blob/9265c964a8a970286e6a4c2adcafc29cc83c253a/nixos/tests/all-tests.nix#L83) why it fails.

```
# libsmbios is unsupported on aarch64
```
