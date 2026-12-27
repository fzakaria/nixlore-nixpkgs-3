From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Sun, 27 Dec 2026 21:55:41 +0000
Message-ID: <554924.rc5068674445@nixpkgs.nixlore.dev>
In-Reply-To: <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.patch.d7c601d34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r5068674445
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227215541.gPjZ2_R4cL_1XmrNsY_-akzgzxTorEMHpqrUZYX_rEQ@z>

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -10,70 +10,60 @@
> [...]
> +
> +          runHook postInstall
> +        '';
> +
> +        passthru = {
> +          updateScript = nix-update-script { };
> +          # .rtp is used by things like programs.tmux.plugins
> +          rtp = "${finalAttrs.finalPackage}/${rtpPath}/${finalAttrs.path or path}/${finalAttrs.rtpFilePath or rtpFilePath}";

`or` because we don't inherit these and need them to work w/ and w/out overrides  

inheriting would change the `drvPath` - I'm okay to make this change in a followup PR but would like to keep this one rebuild-less
