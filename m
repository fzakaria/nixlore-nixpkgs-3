From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 23:17:43 +0000
Message-ID: <31223.rc148943987@nixpkgs.nixlore.dev>
In-Reply-To: <31223.patch.e591f11c259a@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.patch.e591f11c259a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r148943987
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-synapse.nix b/nixos/tests/matrix-synapse.nix
> @@ -0,0 +1,35 @@
> [...]
> +    maintainers = [ corngood ];
> +  };
> +
> +  nodes = {
> +    server_postgres = server;
> +
> +    server_sqlite = args: server args // {
> +      system.stateVersion = "17.09";

Wouldn't it be better for this to just explicitly turn on sqlite? Who knows what other side effects this specific stateVersion might come to have over time.
