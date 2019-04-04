From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Thu, 04 Apr 2019 04:09:35 +0000
Message-ID: <58834.rc272011202@nixpkgs.nixlore.dev>
In-Reply-To: <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r272011202
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,86 +1,41 @@
> [...]
> -
> -  installFlags = buildAndInstallFlags ++ [
> -    "INSTALL_PATH=\${out}"
> -    "install-shared"
> -    "install-static"
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ lz4 zlib zstd bzip2 ];
> +  checkInputs = [ ];

Is `checkInputs` needed? Does cmake automatically do some kind of checking? If we need to turn of checking, can we use `doCheck = false;` instead?
