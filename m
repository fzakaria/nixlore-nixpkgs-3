From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/gitea: test basic git workflow
Date: Wed, 11 Dec 2019 18:25:45 +0000
Message-ID: <75492.rc356760411@nixpkgs.nixlore.dev>
In-Reply-To: <75492.rc356750557@nixpkgs.nixlore.dev>
References: <75492@nixpkgs.nixlore.dev> <75492.rc356750557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75492#discussion_r356760411
X-GitHub-Login: Ma27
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

I clone this repository from `client2`, isn't that sufficient?
