From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 23:56:55 +0000
Message-ID: <597271.rc4807483897@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4807483897
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204235655.Np50FGbzrN9JoQDiFrcrsKUF4UPTcFwi9Xe4SoG0qH0@z>

> diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
> @@ -5,21 +5,68 @@
> [...]
> +          url = null;
> +          "io.element.msc4502.scopes" = [
> +            "urn:matrix:client:io.element.msc4502:rooms:is_joined"
> +          ];
> +          "io.element.msc4512.proxy_prefix" = "rtc/livekit";
> +          "io.element.msc4512.proxy_url" = "http://lk-jwt-service:8080";
> +        }
> +      );

This could probably be stripped down to prevent it from getting stale
