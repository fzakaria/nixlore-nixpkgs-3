From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: refactor and 1.1.5->2.0.0
Date: Tue, 17 Apr 2018 22:32:40 +0000
Message-ID: <38968.rc182262091@nixpkgs.nixlore.dev>
In-Reply-To: <38968.rc181592938@nixpkgs.nixlore.dev>
References: <38968@nixpkgs.nixlore.dev> <38968.rc181592938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38968#discussion_r182262091
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,35 +1,40 @@
> -{ stdenv, buildGoPackage, fetchurl, cmake, xz, which, autoconf }:
> +{ stdenv, buildGoPackage, fetchurl, go, cmake, which, autoconf, libedit }:
>  
> -buildGoPackage rec {
> +stdenv.mkDerivation rec {

This is detected by nix. The problem with go is that string references in binaries are embedded and therefore create a runtime dependency on the compiler.
