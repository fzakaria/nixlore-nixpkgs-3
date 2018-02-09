From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: 5.11.5 -> 5.12.1
Date: Fri, 09 Feb 2018 15:53:52 +0000
Message-ID: <34726.rc167266133@nixpkgs.nixlore.dev>
In-Reply-To: <34726.rc167204204@nixpkgs.nixlore.dev>
References: <34726@nixpkgs.nixlore.dev> <34726.rc167204204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34726#discussion_r167266133
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -21,22 +21,20 @@ mkDerivation {
> [...]
> -        # included upstream for kwin >= 5.11.95
> -        url = "https://github.com/KDE/kwin/commit/cd544890ced4192.diff";
> -        sha256 = "0z5nbcg712v10mskb7r9v0jcx5h8q4ixb7fjbb0kicmzsc266yd5";
> -    })]
> -    ;
> +  patches = copyPathsToStore (lib.readPathsFromFile ./. ./series) ++ [
> +    (fetchpatch {
> +      url = "https://phabricator.kde.org/file/data/ojbvgljuhqxztrdcicoy/PHID-FILE-6wvjkli2blrgw7jei3qg/D26720.diff";

Strange. That was working at some point.

How stable are phabricator urls?
