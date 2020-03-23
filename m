From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix service so it works with mysql80 package
Date: Mon, 23 Mar 2020 18:34:46 +0000
Message-ID: <83042.c602781729@nixpkgs.nixlore.dev>
In-Reply-To: <83042@nixpkgs.nixlore.dev>
References: <83042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83042#issuecomment-602781729
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me used this override

```
  nixpkgs.config.packageOverrides = with lib; pkgs: rec {
    # Nix User Repository
    nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") { inherit pkgs; };

    mariadb.client = nur.repos.izorkin.mariadb_10_3.client;
    mariadb.server = nur.repos.izorkin.mariadb_10_3.server;
  };

```
