From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: Remove references to openssl.dev
Date: Sat, 15 Dec 2018 04:43:09 +0000
Message-ID: <51775.rc241938321@nixpkgs.nixlore.dev>
In-Reply-To: <51775.rc241217323@nixpkgs.nixlore.dev>
References: <51775@nixpkgs.nixlore.dev> <51775.rc241217323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51775#discussion_r241938321
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
> @@ -145,7 +145,11 @@ in stdenv.mkDerivation {
>      # some $TMPDIR references to improve binary reproducibility.
>      # Note that the .pyc file of _sysconfigdata.py should be regenerated!
>      for i in $out/lib/python${majorVersion}/_sysconfigdata*.py $out/lib/python${majorVersion}/config-${majorVersion}m*/Makefile; do
> -      sed -i $i -e "s|-I/nix/store/[^ ']*||g" -e "s|-L/nix/store/[^ ']*||g" -e "s|$TMPDIR|/no-such-path|g"
> +      sed -i $i \
> +        -e "s|-I/nix/store/[^ ']*||g" \

I did some digging, and it looks like `nuke-references` uses `$NIX_STORE`; I updated the PR to use that instead!
