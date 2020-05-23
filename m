From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sat, 23 May 2020 10:49:21 +0000
Message-ID: <88517.rc429535579@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429535579
X-GitHub-Login: puzzlewolf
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

Instead of this, you could declare environment variables here, and read them at build time them with the [`env!` macro](https://doc.rust-lang.org/std/macro.env.html).
