From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Tue, 23 Jan 2018 23:32:11 +0000
Message-ID: <34198.rc163410985@nixpkgs.nixlore.dev>
In-Reply-To: <34198.patch.a0410d92268e@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev> <34198.patch.a0410d92268e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#discussion_r163410985
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    # * .h files installed for static library target only
>    # * .so.0 -> .so link only created in the static library install target
>    buildPhase = ''
> -    make lib-shared lib-static build-shared CC=cc PREFIX=$out
> +    make lib-shared lib-static build-shared CC=${stdenv.cc.targetPrefix}cc AR=${stdenv.cc.bintools.targetPrefix}ar PREFIX=$out

`CC=$CC` `AR=$AR`
