From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 20 Apr 2020 16:28:28 +0000
Message-ID: <83474.rc411518694@nixpkgs.nixlore.dev>
In-Reply-To: <83474.rc411502456@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.rc411502456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r411518694
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/acme-dns.nix b/nixos/modules/services/security/acme-dns.nix
> @@ -0,0 +1,412 @@
> [...]
> +
> +        # NoNewPrivileges is implied by DynamicUser.
> +
> +        # ProtectSystem=strict is implied by DynamicUser.
> +
> +        # ProtectHome is redundant with TemporaryFileSystem.
> +
> +        # PrivateTmp is implied by DynamicUser.

The intent here is to allow cross-referencing against the systemd documentation so that it's easier to check if any hardening option is missing (e.g. because of options being added to new systemd versions), and to ensure that options aren't incorrectly dropped when other sandboxing options that imply them have to be adjusted. I copied this pattern from another local WIP module's sandboxing options and found them helpful for ensuring the service hardening options covered everything they can and made sense together, but I can drop them if you think they're too noisy.
