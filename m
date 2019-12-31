From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Tue, 31 Dec 2019 15:26:51 +0000
Message-ID: <74927.rc362234066@nixpkgs.nixlore.dev>
In-Reply-To: <74927.rc362029099@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.rc362029099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r362234066
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden_rs/default.nix b/pkgs/tools/security/bitwarden_rs/default.nix
> @@ -2,32 +2,31 @@
> [...]
>    RUSTC_BOOTSTRAP = 1;
> 
> -  cargoSha256 = "0p39gqrqdmgqhngp1qyh6jl0sp0ifj5n3bxfqafjbspb4zph3ls4";
> +  cargoSha256 = "03szl83r9mjn08mqkwah8fmzpszci8ay7ki69yx1rgv3zx7npnxk";
> +  cargoBuildFlags = [ "--features sqlite" ];
> +
> +  # FIXME: The rust check phase seems broken due to passing the flags after --.
> +  doCheck = false;

Just passing all cargo flags to cargo test could solve this issue.
