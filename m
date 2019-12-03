From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caddy2: init at 2.0.0-beta10
Date: Tue, 03 Dec 2019 12:03:15 +0000
Message-ID: <74843.rc353138997@nixpkgs.nixlore.dev>
In-Reply-To: <74843.patch.1da64da0014a@nixpkgs.nixlore.dev>
References: <74843@nixpkgs.nixlore.dev> <74843.patch.1da64da0014a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74843#discussion_r353138997
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1312,6 +1312,7 @@ in
>    });
>  
>    caddy = callPackage ../servers/caddy { };
> +  caddy-v2 = callPackage ../servers/caddy/v2.nix { };

I would rather prefer `caddy2` than `caddy-v2` as an attribute name (matching upstream's package name as seen on https://github.com/caddyserver/caddy/releases). `-v` naming convention isn't used anywhere in Nixpkgs (with the exception for `range-v3`, where this is the upstream name).

```suggestion
  caddy2 = callPackage ../servers/caddy/v2.nix { };
```
