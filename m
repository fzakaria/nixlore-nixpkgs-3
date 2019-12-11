From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/gitea: test basic git workflow
Date: Wed, 11 Dec 2019 18:04:13 +0000
Message-ID: <75492.rc356750557@nixpkgs.nixlore.dev>
In-Reply-To: <75492.patch.efd1d1a2115d@nixpkgs.nixlore.dev>
References: <75492@nixpkgs.nixlore.dev> <75492.patch.efd1d1a2115d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75492#discussion_r356750557
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -6,64 +6,99 @@
> [...]
> -    '';
> -  };
> +      gitea_server.succeed(
> +          "curl --fail -X POST http://localhost:3000/api/v1/user/repos "
> +          + "-H 'Accept: application/json' -H 'Content-Type: application/json' "
> +          + f"-H 'Authorization: token {api_token}'"
> +          + ' -d \'{"auto_init":false, "description":"string", "license":"mit", "name":"repo", "private":false}\'''
> +      )

Maybe it's an idea to check if the repo exists from one of the clients? May be redundant, but since you only call the api from the gitea server itself it may be an idea.
