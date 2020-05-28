From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Thu, 28 May 2020 09:51:27 +0000
Message-ID: <85842.rc431716206@nixpkgs.nixlore.dev>
In-Reply-To: <85842.rc430678532@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.rc430678532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r431716206
X-GitHub-Login: aanderse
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

If there are multiple package versions available, build time configuration options, or it is common to specify a custom package this is convenient, otherwise an `overlay` is generally the preferred way to do this in my opinion.
