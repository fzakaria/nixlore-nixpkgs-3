From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 13:41:13 +0000
Message-ID: <40990.rc190249879@nixpkgs.nixlore.dev>
In-Reply-To: <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190249879
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -25,21 +27,52 @@ stdenv.mkDerivation rec {
> [...]
> +      execve("${bash}/bin/bash", argv, environ);
> +      return 0;
> +    }
>    '';
> 
> -  postPatch = ''
> +  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -F${CoreFoundation}/Library/Frameworks -F${CoreServices}/Library/Frameworks -F${Foundation}/Library/Frameworks"

Ideally we wouldn't need to specify these explicitly, as https://github.com/NixOS/nixpkgs/blob/bbcaf78350d87c4657b1a2451132535467a454eb/pkgs/build-support/bintools-wrapper/setup-hook.sh should add these automatically, like it does `-L` flags, and like how https://github.com/NixOS/nixpkgs/blob/bbcaf78350d87c4657b1a2451132535467a454eb/pkgs/build-support/cc-wrapper/setup-hook.sh adds `-F` flags, but when I tried to fix that I found out a bunch of packages are finicky on macOS so I gave up.
