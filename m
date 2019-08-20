From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix cross-compilation; fixes #66742
Date: Tue, 20 Aug 2019 08:13:00 +0000
Message-ID: <66883.rc315559198@nixpkgs.nixlore.dev>
In-Reply-To: <66883.rc315094050@nixpkgs.nixlore.dev>
References: <66883@nixpkgs.nixlore.dev> <66883.rc315094050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66883#discussion_r315559198
X-GitHub-Login: 7c6f434c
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

Looks reasonable
