From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Sun, 27 Dec 2026 21:59:24 +0000
Message-ID: <554924.rc5068690016@nixpkgs.nixlore.dev>
In-Reply-To: <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r5068690016
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227215924.SkQTHQyPW2xQr2O6UUJYstvoSLiGU890KAuU2UPknuA@z>

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -10,70 +10,60 @@
> [...]
> +          preInstall
> +          postInstall
> +          ;
> +
> +        installPhase = ''
> +          runHook preInstall
> +
> +          target=$out/${rtpPath}/${finalAttrs.path or path}

same here
