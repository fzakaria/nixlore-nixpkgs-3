From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Thu, 14 May 2020 10:50:54 +0000
Message-ID: <87369.rc425046418@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485059@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r425046418
X-GitHub-Login: aanderse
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

@SFrijters in my **opinion** when you can specify an `openFirewall` option combined with a `port`(s) option I think this is a great pattern. As this is It really just copies an existing option, providing no value on its own.

Maybe someone else will weigh in on this with their opinion too.

BTW there is a `types.port` which would be preferred if you're keeping this.
