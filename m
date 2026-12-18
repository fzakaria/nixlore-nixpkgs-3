From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ccache: love and attention
Date: Fri, 18 Dec 2026 13:33:33 +0000
Message-ID: <592824.rc4978078696@nixpkgs.nixlore.dev>
In-Reply-To: <592824.patch.1abe4c8e08a7@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev> <592824.patch.1abe4c8e08a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824#discussion_r4978078696
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218133333.GrPQ-wToqYKzE5Vb4IwHwQQh3iBPJUcFIMeCNfMf39M@z>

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

One thing I'm not sure about is automatically configuring `nix.settings.extra-sandbox-paths` along with `programs.ccache.enable = true`. To me this seems like a potential sandbox security vulnerability, especially since this will affect people who already have the module enabled (who likely won't be aware of this new security risk).

Right now, the only other places that automatically configure `extra-sandbox-paths` set it in the context of virtualization:
- `boot.binfmt.addEmulatedSystemsToNixSandbox = true`
- `virtualisation.rosetta.enable = true`
- `nixos/modules/profiles/nix-builder.nix` (imported by `nix-builder-vz-vm.nix` & `nix-builder-vm.nix`, and not available through a NixOS module)

I suppose `ccache` could be seen as a kind of "virtualization", but I would be more confident merging this if we  required a new option, something like `programs.ccache.addCacheToNixSandbox`.
