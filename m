From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Sun, 14 Apr 2019 13:42:48 +0000
Message-ID: <59424.rc275157635@nixpkgs.nixlore.dev>
In-Reply-To: <59424.patch.68c6f3f27e74@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.patch.68c6f3f27e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r275157635
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/journalwatch/default.nix b/pkgs/tools/system/journalwatch/default.nix
> @@ -1,15 +1,16 @@
> -{ stdenv, buildPythonPackage, fetchurl, pythonOlder, systemd, pytest }:
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder, systemd, pytest }:
>  
>  buildPythonPackage rec {
>    pname = "journalwatch";
>    name = "${pname}-${version}";

While you're in here cleaning up would you mind removing this as it is no longer required?
