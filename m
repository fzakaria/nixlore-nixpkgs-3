From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 07:56:46 +0000
Message-ID: <47378.rc220460069@nixpkgs.nixlore.dev>
In-Reply-To: <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220460069
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sublime-merge/common.nix b/pkgs/development/tools/sublime-merge/common.nix
> @@ -0,0 +1,87 @@
> [...]
> +      mkdir -p $out
> +      cp -prvd * $out/
> +
> +      # We can't just call /usr/bin/env bash because a relocation error occurs
> +      # when trying to run a build from within Sublime Merge
> +      ln -s ${bash}/bin/bash $out/sublime_bash
> +      wrapProgram $out/sublime_bash \
> +        --set LD_PRELOAD "${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}/libgcc_s.so.1"

This is weird so. Does it not like `libredirect`? You could use `makeWrapper` to create `sublime_bash` directly instead of having the symlink first.
