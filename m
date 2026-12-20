From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: sort the meson options, enable strictDeps
Date: Sun, 20 Dec 2026 16:11:06 +0000
Message-ID: <594846.rc4993829524@nixpkgs.nixlore.dev>
In-Reply-To: <594846.patch.36ca02a249cf@nixpkgs.nixlore.dev>
References: <594846@nixpkgs.nixlore.dev> <594846.patch.36ca02a249cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594846#discussion_r4993829524
X-GitHub-Login: RaitoBezarius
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

Theoretically speaking, this is a semantical change, but this only change things for unsandboxed builds of systemd, so I think this is fine.
