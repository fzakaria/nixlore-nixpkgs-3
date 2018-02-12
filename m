From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: 5.11.5 -> 5.12.1
Date: Mon, 12 Feb 2018 01:41:36 +0000
Message-ID: <34726.rc167459814@nixpkgs.nixlore.dev>
In-Reply-To: <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
References: <34726@nixpkgs.nixlore.dev> <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34726#discussion_r167459814
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -21,22 +21,21 @@ mkDerivation {
> [...]
> -    ++ [(fetchpatch {
> -        name = "cmake-3.10.diff";
> -        # included upstream for kwin >= 5.11.95
> -        url = "https://github.com/KDE/kwin/commit/cd544890ced4192.diff";
> -        sha256 = "0z5nbcg712v10mskb7r9v0jcx5h8q4ixb7fjbb0kicmzsc266yd5";
> -    })]
> -    ;
> +  patches = copyPathsToStore (lib.readPathsFromFile ./. ./series) ++ [

Please add in a comment mentioning when we can drop this patch again.
