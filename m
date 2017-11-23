From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: Add a NixOS service
Date: Thu, 23 Nov 2017 10:41:53 +0000
Message-ID: <31880.rc152768208@nixpkgs.nixlore.dev>
In-Reply-To: <31880.patch.cb46b2eacdf6@nixpkgs.nixlore.dev>
References: <31880@nixpkgs.nixlore.dev> <31880.patch.cb46b2eacdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31880#discussion_r152768208
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +      script = ''
> +        exec ${pkgs.arangodb}/bin/arangod     \
> +          --database.directory ${stateDir}    \
> +          --javascript.app-path ${stateDir}   \
> +          --log.file ${stateDir}/arangodb.log \
> +          --working-directory ${stateDir}     \
> +          --cluster.password root             \

Is it a secure default to hard-code passwords?
