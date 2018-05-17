From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elfutils: add patch that fixes compilation under gcc8
Date: Thu, 17 May 2018 23:01:36 +0000
Message-ID: <40705.rc189125436@nixpkgs.nixlore.dev>
In-Reply-To: <40705.rc189119829@nixpkgs.nixlore.dev>
References: <40705@nixpkgs.nixlore.dev> <40705.rc189119829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40705#discussion_r189125436
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -10,7 +10,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0rp0r54z44is49c594qy7hr211nhb00aa5y7z74vsybbaxslg10z";
>    };
>  
> -  patches = ./debug-info-from-env.patch;
> +  patches = [
> +    ./debug-info-from-env.patch
> +    # From: https://patchwork.openembedded.org/patch/149575/
> +    ./0001-Ensure-that-packed-structs-follow-the-gcc-memory-lay.patch

Is that also possible if it's a patch within a patch? (The patch that is linked adds a patch file, it isn't just the patch)
