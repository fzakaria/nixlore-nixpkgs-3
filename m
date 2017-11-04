From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 23:25:51 +0000
Message-ID: <31223.rc148944092@nixpkgs.nixlore.dev>
In-Reply-To: <31223.rc148943987@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.rc148943987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r148944092
X-GitHub-Login: corngood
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

Yeah, I guess I originally intended to verify that it was using the correct db for each stateVersion, but I didn't actually test for it.  I suppose the stateVersion logic is pretty simple, and it would be more intuitive to explicitly test the backends.
