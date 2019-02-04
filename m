From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 04 Feb 2019 23:58:14 +0000
Message-ID: <55179.rc253694257@nixpkgs.nixlore.dev>
In-Reply-To: <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253694257
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,148 @@
> [...]
> +        };
> +
> +        environment = mkOption {
> +          type = with types; attrsOf str;
> +          default = {};
> +          description = "Environment variables to set for this container.";
> +          example = {
> +            DATABASE_HOST = "db.example.com";

Need to use
```nix
literalExample ''
  {
    DATABASE_HOST = ...
    ...
  }
''
```

To have this show up correctly in the docs, otherwise all line breaks disappear.

Same for the `ports` and `volumes` options
