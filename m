From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 26 Apr 2019 11:53:05 +0000
Message-ID: <44086.rc278915895@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r278915895
X-GitHub-Login: dotlambda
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

In the future, this should be replaced by tmpfiles.d: https://github.com/NixOS/nixpkgs/pull/56265. But let's leave that for a future PR.
