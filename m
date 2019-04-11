From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Thu, 11 Apr 2019 15:17:56 +0000
Message-ID: <59292.rc274478098@nixpkgs.nixlore.dev>
In-Reply-To: <59292.rc274255101@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.rc274255101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274478098
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  configurePhase = ''
> +    mkdir -p build
> +    cd build
> +    cmake -L ../
> +  '';
> +
> +  installPhase = ''

When removing this, I get:
```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/ysx12ay7qd8cvaf5k575zyhpqp35ifi3-postgresql-9.6.7-lib/lib/libpgrouting-2.6.so
CMake Error at cmake_install.cmake:50 (file):
  file INSTALL cannot copy file
  "/tmp/nix-build-pgrouting-2.6.2.drv-0/pgrouting-v2.6.2-src/build/lib/libpgrouting-2.6.so"
  to
  "/nix/store/ysx12ay7qd8cvaf5k575zyhpqp35ifi3-postgresql-9.6.7-lib/lib/libpgrouting-2.6.so".
```
Other pg extensions have a similar `installPhase` so maybe we should keep it as it is.
