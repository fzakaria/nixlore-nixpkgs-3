From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 22:12:59 +0000
Message-ID: <75592.rc357853458@nixpkgs.nixlore.dev>
In-Reply-To: <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev> <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#discussion_r357853458
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -42,38 +48,39 @@ pkgs.stdenv.mkDerivation {
> [...]
>  
>        (
>        echo "copying files to image..."
> -      cd ./files
> -      cptofs -t ext4 -i $out ./* /
> +      pushd ./files
> +      cptofs -t ext4 -i ../$img ./* /
> +      popd

Revert to `cd ./files`; the subshell is safer than `pushd/popd` here. The subshell (marked by the parentheses) does not change the PWD outside of the parentheses.

This change is basically a no-op adding a line to the code :).
