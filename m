From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Fri, 04 May 2018 03:54:17 +0000
Message-ID: <39420.rc185986886@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc185943828@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc185943828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r185986886
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
>      '';
>  
>    makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "AR=${stdenv.cc.targetPrefix}ar"

Hmm, I could have sworn I cherry-picked this one for a reason but indeed I haven't seen a failure yet after reverting it. Very odd.
