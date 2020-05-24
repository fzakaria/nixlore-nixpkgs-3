From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sun, 24 May 2020 16:17:49 +0000
Message-ID: <88517.rc429652220@nixpkgs.nixlore.dev>
In-Reply-To: <88517.rc429535579@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.rc429535579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429652220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/default.nix b/nixos/modules/programs/command-not-found/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  name = "command-not-found";
> +  src = ./rust;
> +  postConfigure = ''
> +    substituteInPlace src/config.rs \
> +      --replace '@DB_PATH@' '${dbPath}' \
> +      --replace '@NIX_SYSTEM@' '${stdenv.system}' \
> +  '';

Fixed.
