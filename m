From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 04:16:31 +0000
Message-ID: <53261.rc244910147@nixpkgs.nixlore.dev>
In-Reply-To: <53261.rc244907294@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.rc244907294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r244910147
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, python3Packages, fetchurl }:
> +
> +python3Packages.buildPythonApplication rec {
> +  version = "1.0.0";
> +  src = fetchurl {
> +    url = "https://github.com/egh/ledger-autosync/archive/v${version}.tar.gz";

`fetchFromGitHub` uses `fetchzip` under the hood. A succinct description of what that does can be seen [here](https://github.com/NixOS/nixpkgs/blob/812a89f46e1a020768980be88071d4e0f025264f/pkgs/build-support/fetchzip/default.nix#L1).

> Is it the git tree tarred and gzipped? It's not the commit sha hash.

Simply put it's a hash of the content and not the archive, which is subject to change.
