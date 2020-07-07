From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Tue, 07 Jul 2020 19:22:13 +0000
Message-ID: <87369.rc451090068@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485059@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r451090068
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urserver.nix b/nixos/modules/services/x11/urserver.nix
> @@ -0,0 +1,72 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable Unified Remote server.
> +      '';
> +    };
> +
> +    usedTCPPorts = mkOption {

@SFrijters See discussion at https://github.com/NixOS/rfcs/pull/42 for why some people, my self included, are against adding redundant options - I claim the less is the better.
