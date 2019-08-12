From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Mon, 12 Aug 2019 22:41:11 +0000
Message-ID: <65221.rc313158562@nixpkgs.nixlore.dev>
In-Reply-To: <65221.rc310394295@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.rc310394295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r313158562
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14594,6 +14594,13 @@ in
>      boost = boost159;
>    };
>  
> +  mysql80 = callPackage ../servers/sql/mysql/8.0.x.nix {
> +    inherit (darwin) cctools developer_cmds;
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +    boost = boost169;
> +    stdenv = pkgs.clangStdenv;

Marking comment resolved based on @orivej's updates.
