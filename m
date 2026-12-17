From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Thu, 17 Dec 2026 14:26:23 +0000
Message-ID: <574229.rc4963662096@nixpkgs.nixlore.dev>
In-Reply-To: <574229.rc4963000801@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.rc4963000801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4963662096
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -89,6 +90,21 @@ in
> [...]
> +          directory available as `$out`, allowing extra files to be
> +          created.
> +
> +          This is typically only useful if you've also set `package` to a
> +          dnscache variant that supports additional configuration data of some
> +          kind.
> +        '';
> +      };

Well, we are not rebuilding package (as in re-compiling C sources), we are rebuilding chroot directory, which is fast -- couple mkdir and echo in the default configuration.

Or I misunderstood your concern?
