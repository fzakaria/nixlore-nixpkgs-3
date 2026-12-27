From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Sun, 27 Dec 2026 22:00:03 +0000
Message-ID: <554924.rc5068692473@nixpkgs.nixlore.dev>
In-Reply-To: <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r5068692473
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227220003.gamtPiaYJmDXcJ5naxYbcDwgJIKZFv9S5-i_JrbKOWg@z>

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -10,70 +10,60 @@
> [...]
> +        addonInfo ? null,
> +        preInstall ? "",
> +        postInstall ? "",
> +        path ? lib.getName finalAttrs.pluginName,
> +        ...
> +      }:
> +      {
> +        pname = (finalAttrs.namePrefix or namePrefix) + finalAttrs.pluginName;

and here
