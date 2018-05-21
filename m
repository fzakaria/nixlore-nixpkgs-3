From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 21 May 2018 10:29:10 +0000
Message-ID: <39482.rc189552064@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc189551583@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc189551583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189552064
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -74,47 +80,56 @@ in
> [...]
> +${optionalString (cfg.sslCertificate != null) " -S ${cfg.sslCertificate}"}\
> +${optionalString (cfg.listenAddress != null) " -a ${cfg.listenAddress}"}\
> +${optionalString (cfg.cacheSize != null) " -c ${toString cfg.cacheSize}"}\
> +${optionalString (cfg.compressTraffic) " -g"}\
> +${optionalString (cfg.assumeReverseProxy) " -r"}\
> +${optionalString (cfg.httpsOnly) " -s"} start
> +rm -f /run/meguca/start
> +EOF

**Update** just saw the `script` reference above. This can be just inlined, no need to create a separate script.
