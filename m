From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix cross-compilation; fixes #66742
Date: Mon, 19 Aug 2019 08:54:40 +0000
Message-ID: <66883.rc315102534@nixpkgs.nixlore.dev>
In-Reply-To: <66883.rc315094050@nixpkgs.nixlore.dev>
References: <66883@nixpkgs.nixlore.dev> <66883.rc315094050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66883#discussion_r315102534
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -40,14 +40,17 @@ self = stdenv.mkDerivation rec {
>      "PLAT=macosx"
>    ] else [
>      "PLAT=linux"
> -  ])
> +  ]) ++ (if stdenv.buildPlatform != stdenv.hostPlatform then [

@teto Additionally, this shouldn't cause a rebuild for people who are not cross-compiling!
