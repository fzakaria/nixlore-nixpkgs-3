From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickserve: init at 2018
Date: Tue, 09 Oct 2018 13:15:20 +0000
Message-ID: <48083.rc223694786@nixpkgs.nixlore.dev>
In-Reply-To: <48083.patch.2b71c6b4d77d@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev> <48083.patch.2b71c6b4d77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083#discussion_r223694786
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/quickserve/default.nix b/pkgs/tools/networking/quickserve/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchzip, python3, python3Packages, writeScript }: let
> +  threaded_servers = python3Packages.buildPythonPackage {

I think it would be more clean if the threaded_server module is included into `pkgs/python-modules` instead of inlining it here.
