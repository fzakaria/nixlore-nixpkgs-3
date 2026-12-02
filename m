From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Wed, 02 Dec 2026 04:42:06 +0000
Message-ID: <587988.rc4764833358@nixpkgs.nixlore.dev>
In-Reply-To: <587988.rc4762322748@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev> <587988.rc4762322748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#discussion_r4764833358
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202044206.kh66evrrx-MePn0iYFGS5odwMO9y6TuKkIFYy0ZnevU@z>

> diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
> @@ -0,0 +1,281 @@
> [...]
> +  systemd,
> +  uv,
> +  virtiofsd,
> +  vulkan-loader,
> +  xdg-utils,
> +  # Needed to import Chrome data on KDE, pulls in Qt
> +  withKwallet ? false,
> +  # Deprecated, local Cowork tasks started before October 2026 run in a QEMU/KVM VM

The option to create new local VM sessions doesn't exist anymore, but upstream still ships with QEMU/KVM to support sessions started before it. Removing support for it on our end would have low impact, but having the option with default false has virtually no cost, and follows upstream gradual deprecation process.
