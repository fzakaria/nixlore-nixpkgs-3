From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.2.3 -> 1.3.0
Date: Thu, 29 Aug 2019 02:14:22 +0000
Message-ID: <67660.rc318861426@nixpkgs.nixlore.dev>
In-Reply-To: <67660.patch.8de860b60d0d@nixpkgs.nixlore.dev>
References: <67660@nixpkgs.nixlore.dev> <67660.patch.8de860b60d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67660#discussion_r318861426
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -1,20 +1,29 @@
> [...]
>    };
>  
>    buildInputs = [ git gnupg pass qtbase qtsvg qttools ];
>  
>    nativeBuildInputs = [ makeWrapper qmake ];
>  
> +  patches = [
> +    (fetchpatch {  # Fix missing app icon on Wayland

If this commit is already in master, please put a comment about which version will no longer require the patch.
