From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Mon, 31 Aug 2026 15:05:50 +0000
Message-ID: <554924.rc3895676069@nixpkgs.nixlore.dev>
In-Reply-To: <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r3895676069
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831150550.9lSXccXLR3v_2LvFGYsHUX6ZOpC60X5bwPWrH2YCoYU@z>

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -10,70 +10,61 @@
> [...]
> +          unpackPhase
> +          configurePhase
> +          buildPhase
> +          addonInfo
> +          preInstall
> +          postInstall
> +          ;
> +

anything without a pattern-match default does not need to be (and should not be) inherited.
