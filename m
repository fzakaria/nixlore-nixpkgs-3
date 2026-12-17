From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Thu, 17 Dec 2026 14:30:46 +0000
Message-ID: <574229.rc4963724949@nixpkgs.nixlore.dev>
In-Reply-To: <574229.rc4963000801@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.rc4963000801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4963724949
X-GitHub-Login: h7x4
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

Right, no, you understood it correctly. I just read the diff incorrectly 😅
