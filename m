From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (hitch + nixos/services/hitch): (init at 1.4.8)
Date: Wed, 25 Apr 2018 03:31:41 +0000
Message-ID: <39358.rc183936171@nixpkgs.nixlore.dev>
In-Reply-To: <39358.rc183666793@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev> <39358.rc183666793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358#discussion_r183936171
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      preStart = ''
> +        ${pkgs.hitch}/sbin/hitch -t --config ${hitchConfig}
> +        mkdir -p ${cfg.ocspStaplingDir}
> +        chown -R hitch:hitch ${cfg.ocspStaplingDir}
> +      '';
> +      postStop = ''
> +        rm -rf ${cfg.ocspStaplingDir}
> +      '';

Hmm. We can do that, but then the runtime directory will be owned by root in this case, no?
