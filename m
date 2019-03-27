From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailcatcher: init module for existing package
Date: Wed, 27 Mar 2019 12:57:02 +0000
Message-ID: <58432.rc269546423@nixpkgs.nixlore.dev>
In-Reply-To: <58432.patch.395ec8c0d4e1@nixpkgs.nixlore.dev>
References: <58432@nixpkgs.nixlore.dev> <58432.patch.395ec8c0d4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58432#discussion_r269546423
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailcatcher.nix b/nixos/modules/services/mail/mailcatcher.nix
> @@ -0,0 +1,65 @@
> [...]
> +      http.ip = mkOption {
> +        type = types.str;
> +        default = "127.0.0.1";
> +        description = "The ip address of the http server.";
> +      };
> +
> +      http.port = mkOption {
> +        type = types.int;

There's a `types.port` which fits better here.
