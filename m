From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: added new patch data-dirs-from-nix-profiles.patch
Date: Mon, 09 Oct 2017 16:33:34 +0000
Message-ID: <30234.rc143518750@nixpkgs.nixlore.dev>
In-Reply-To: <30234.patch.ba4cefe4ae70@nixpkgs.nixlore.dev>
References: <30234@nixpkgs.nixlore.dev> <30234.patch.ba4cefe4ae70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30234#discussion_r143518750
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
> @@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
> 
>    patchPhase = ''
>      patch interfaces/cc/aspell.h < ${./clang.patch}
> +    patch -p1 < ${./data-dirs-from-nix-profiles.patch}

This needs to be an optional patch, because looking for `NIX_PROFILES` is basically an impurity. See the `if [ -z "\$ASPELL_CONF" ]; then` in the code that is removed. This is important for `aspellWithPackages`.
