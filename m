From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Thu, 28 May 2020 07:42:13 +0000
Message-ID: <85842.rc431641771@nixpkgs.nixlore.dev>
In-Reply-To: <85842.rc430678532@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.rc430678532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r431641771
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/whitebophir.nix b/nixos/modules/services/web-apps/whitebophir.nix
> @@ -0,0 +1,54 @@
> [...]
> +        description = ''
> +          If enabled, start the online collaborative whiteboard server
> +          whitebophir. Persistent state will be maintained under
> +          <filename>/var/lib/whitebophir</filename>.
> +        '';
> +      };
> +
> +      package = mkOption {

I got the impression that this is the way it's usually done (for instance cryptpad is the same). I imagine this can be useful if you want to override the service with a custom version of whitebophir, which might actually hapen because whitebophir is so easily hackable. :-)
