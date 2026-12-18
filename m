From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ccache: love and attention
Date: Fri, 18 Dec 2026 23:56:22 +0000
Message-ID: <592824.rc4984784510@nixpkgs.nixlore.dev>
In-Reply-To: <592824.rc4978078696@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev> <592824.rc4978078696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824#discussion_r4984784510
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
> @@ -48,7 +105,22 @@ in
> [...]
> -      systemd.tmpfiles.rules = [ "d ${cfg.cacheDir} 0770 ${cfg.owner} ${cfg.group} -" ];
> +      nix.settings.extra-sandbox-paths = [
> +        cfg.cacheDir
> +        ccacheConfigFile
> +        "/etc/ccache.conf=${pkgs.writeText "ccache.conf" ''
> +          cache_dir = ${cfg.cacheDir}
> +        ''}"
> +      ];

Well, `ccacheStdenv`, and therefore this module, is unusable if the build is sandboxed and the cache dir isn't added to the sandbox — any attempt to run the compiler will error out. Maybe having the cache dir in the sandbox is a security risk, but (A) it has been and still is necessary for the module to function, if sandboxing is enabled, and therefore (B) it's one that any actual user of this module has already accepted, albeit by adding it themselves. The only new paths added here are from the Nix store, which should be safe. So I don't think a new option, one that would basically always have to be set to `true` in order for the module to work (if sandboxing is enabled — and if it isn't, this is all moot), would make sense.

Maybe the option documentation should be louder, for new users? I can imagine adding something to `programs.ccache.enable` that explains that the option adds the cache dir to their sandbox, and that users should consider the security implications of this.
