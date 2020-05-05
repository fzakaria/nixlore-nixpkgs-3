From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: add uefi support
Date: Tue, 05 May 2020 02:09:15 +0000
Message-ID: <85094.rc419828631@nixpkgs.nixlore.dev>
In-Reply-To: <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
References: <85094@nixpkgs.nixlore.dev> <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85094#discussion_r419828631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -20,9 +22,9 @@ stdenv.mkDerivation {
>        url = mkURL "fa1349f1" "0002-gfxboot-menu-label.patch";
>        sha256 = "06ifgzbpjj4picpj17zgprsfi501zf4pp85qjjgn29i5rs291zni";
>      })
> -    (fetchurl {
> -      url = mkURL "477e56d2" "0005-gnu-efi-version-compatibility.patch";
> -      sha256 = "041568b4abb79wynyps1n04lg4fr26rc3sbjncz99pp0mbz0ajlm";
> +    (fetchpatch {
> +      url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/0005-gnu-efi-version-compatibility.patch?h=packages/syslinux";

This is not a static URL, you need to pin it to Arch git commit.
