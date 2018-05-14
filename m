From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Add extra framework dirs
Date: Mon, 14 May 2018 23:14:50 +0000
Message-ID: <40442.rc188125874@nixpkgs.nixlore.dev>
In-Reply-To: <40442.rc187804953@nixpkgs.nixlore.dev>
References: <40442@nixpkgs.nixlore.dev> <40442.rc187804953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40442#discussion_r188125874
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -242,6 +242,9 @@ stdenv.mkDerivation ({
>        if [ -d "$p/lib" ]; then
>          configureFlags+=" --extra-lib-dirs=$p/lib"
>        fi
> +      if [[ -d "$p/Library/Frameworks" ]]; then

Which is preferred? I think Library & System are often used by Apple kind if like usr is on Linux. At least it seems like we can move them to all be /Frameworks
