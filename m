From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 22 Jun 2019 10:38:56 +0000
Message-ID: <62175.rc296441791@nixpkgs.nixlore.dev>
In-Reply-To: <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev> <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#discussion_r296441791
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -0,0 +1,363 @@
> [...]
> +          type = types.submodule ({
> +            options = import ../web-servers/apache-httpd/per-server-options.nix {
> +              inherit lib;
> +              forMainServer = false;
> +            };
> +          });
> +          example = {
> +            hostName = "wordpress.example.org";

You need to use
```nix
literalExample ''{
  hostName = ...
}''
```

to have it show up correctly in the manual
