From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 29 Apr 2019 10:05:08 +0000
Message-ID: <44086.rc279303465@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc278915895@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc278915895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r279303465
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -0,0 +1,194 @@
> [...]
> +        fi
> +      '';
> +    in
> +      {
> +        systemd.services.paperless-consumer = {
> +          description = "Paperless document consumer";
> +          serviceConfig = {
> +            PermissionsStartOnly = true;

`tmpfiles.d` really simplifies the implementation. Fixed here: https://github.com/NixOS/nixpkgs/pull/44086/commits/b5391a0db58a73b10f85e3bd32d73943122e9982
