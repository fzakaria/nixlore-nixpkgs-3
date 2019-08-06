From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Tue, 06 Aug 2019 23:22:45 +0000
Message-ID: <65221.rc311314759@nixpkgs.nixlore.dev>
In-Reply-To: <65221.rc311281075@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.rc311281075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r311314759
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
> @@ -45,6 +45,7 @@ self = stdenv.mkDerivation rec {
>      "-DWITH_ARCHIVE_STORAGE_ENGINE=yes"
>      "-DWITH_BLACKHOLE_STORAGE_ENGINE=yes"
>      "-DWITH_FEDERATED_STORAGE_ENGINE=yes"
> +    "-DWITH_ROUTER=no" ## mysqlrouter is new addition in 8.0 source-tree, but it currently fails to build on Darwin (tested: macOS 10.12.6 + mysql 8.0.17)

If it's dealer's-choice, then I'd lean toward clean "off" since I don't use `mysqlrouter` but do rely on portability between nix's Linux/Darwin environments. But that opinion isn't super-strong - if it's general-practice round here to do a toggle like that, then I'm happy to put the toggle in.
