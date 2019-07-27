From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [security] [19.03-backport] matrix-synapse: 0.99.5.2 -> 1.2.1
Date: Sat, 27 Jul 2019 12:01:09 +0000
Message-ID: <65464.rc307963250@nixpkgs.nixlore.dev>
In-Reply-To: <65464.patch.643a5be1aa1a@nixpkgs.nixlore.dev>
References: <65464@nixpkgs.nixlore.dev> <65464.patch.643a5be1aa1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65464#discussion_r307963250
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,8 +1,20 @@
> [...]
>  , enableSystemd ? stdenv.isLinux
>  }:
>  
> -with python3.pkgs;
> +with python3.pkgs.override {
> +  overrides = self: super: {
> +    service-identity = super.service-identity.overrideAttrs (oldAttrs: rec {
> +      version = "18.1.0";

Could you add a comment line to the `service-identity` package saying its version was duplicated here, in case a security vulnerability arises over there so that people know to upgrade here too.
