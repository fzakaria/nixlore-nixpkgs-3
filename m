From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] aarch64: ZHF for aarch64 (1/??)
Date: Mon, 10 Dec 2018 05:38:21 +0000
Message-ID: <51813.rc240088623@nixpkgs.nixlore.dev>
In-Reply-To: <51813.patch.abcb25bd8df9@nixpkgs.nixlore.dev>
References: <51813@nixpkgs.nixlore.dev> <51813.patch.abcb25bd8df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51813#discussion_r240088623
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
> @@ -42,7 +42,11 @@ in
>        enable = mkEnableOption "Aerospike server";
>  
>        package = mkOption {
> -        default = pkgs.aerospike;
> +        default =

Wouldn't specifying `defaultText` be a better solution? Then no one would need to evaluate `aerospike` to have access to the NixOS manual.
