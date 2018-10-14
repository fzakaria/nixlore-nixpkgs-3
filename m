From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: Fix daemon config not being found
Date: Sun, 14 Oct 2018 18:10:18 +0000
Message-ID: <48427.rc225002708@nixpkgs.nixlore.dev>
In-Reply-To: <48427.patch.6af44f4d9196@nixpkgs.nixlore.dev>
References: <48427@nixpkgs.nixlore.dev> <48427.patch.6af44f4d9196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48427#discussion_r225002708
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -46,6 +46,11 @@ in stdenv.mkDerivation {
>  
>      patchShebangs .
>      substituteInPlace data/installed-tests/fwupdmgr.test.in --subst-var-by installedtestsdir "$installedTests/share/installed-tests/fwupd"
> +
> +    # /etc/daemon.conf
> +    substituteInPlace meson.build --replace \

Could you use a patch file instead? It will be more clear when the pattern no longer matches.
