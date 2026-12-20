From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: sort the meson options, enable strictDeps
Date: Sun, 20 Dec 2026 16:49:12 +0000
Message-ID: <594846.rc4993991745@nixpkgs.nixlore.dev>
In-Reply-To: <594846.rc4993829524@nixpkgs.nixlore.dev>
References: <594846@nixpkgs.nixlore.dev> <594846.rc4993829524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594846#discussion_r4993991745
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -395,200 +396,180 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (lib.mesonEnable "ukify" withUkify)
> -    (lib.mesonEnable "kmod" withKmod)
> +    (lib.mesonEnable "pwquality" withPasswordQuality)
>      (lib.mesonEnable "qrencode" withQrencode)
> -    (lib.mesonEnable "vmspawn" withVmspawn)
> -    (lib.mesonEnable "libarchive" withLibarchive)
> +    (lib.mesonEnable "tpm2" withTpm2Tss)
> +    (lib.mesonOption "vmlinux-h" (if vmlinux-btf != null then "provided" else "disabled"))

I just added this to the commit message -- because it only affects non-sandboxed builds I don't think it needs a separate commit
