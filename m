From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Mon, 31 Aug 2026 15:07:53 +0000
Message-ID: <554924.rc3895691765@nixpkgs.nixlore.dev>
In-Reply-To: <554924.patch.a0e46caa4a6c@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.patch.a0e46caa4a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r3895691765
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831150753.c080CYT2xRFRBt0vrRXPoC_CIQvCKNWpvRsTY8aYt9c@z>

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -10,70 +10,61 @@
> [...]
> +        namePrefix ? "tmuxplugin-",
> +        src,
> +        unpackPhase ? "",
> +        configurePhase ? ":",
> +        buildPhase ? ":",
> +        addonInfo ? null,
> +        preInstall ? "",
> +        postInstall ? "",

I don't think the empty string ones need to be defaulted, but it may not be worth it to change in this PR
