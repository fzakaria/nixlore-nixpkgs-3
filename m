From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickserve: init at 2018
Date: Tue, 09 Oct 2018 14:11:31 +0000
Message-ID: <48083.rc223717538@nixpkgs.nixlore.dev>
In-Reply-To: <48083.rc223694786@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev> <48083.rc223694786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083#discussion_r223717538
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/quickserve/default.nix b/pkgs/tools/networking/quickserve/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchzip, python3, python3Packages, writeScript }: let
> +  threaded_servers = python3Packages.buildPythonPackage {

IMHO, this would only make sense if it would ever be used by something else than quickserve.
But now threaded_server is basically quickserve.
