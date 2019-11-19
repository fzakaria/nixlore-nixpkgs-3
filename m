From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Tue, 19 Nov 2019 14:04:44 +0000
Message-ID: <73574.rc347940464@nixpkgs.nixlore.dev>
In-Reply-To: <73574.patch.a3e008420e8d@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.patch.a3e008420e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r347940464
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/wrapper.nix b/pkgs/development/tools/misc/gdb/wrapper.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, makeWrapper, gdb-unwrapped, safePaths }:
> +
> +let
> +  gdb = gdb-unwrapped;
> +in
> +  stdenv.mkDerivation {
> +    name = gdb.name;
> +    buildInputs = [ makeWrapper ];

`nativeBuildInputs`
