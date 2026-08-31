From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Mon, 31 Aug 2026 15:10:58 +0000
Message-ID: <554924.rc3895715808@nixpkgs.nixlore.dev>
In-Reply-To: <554924.patch.a0e46caa4a6c@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.patch.a0e46caa4a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r3895715808
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831151058.JZGjqSvp0tpF5YqaYZmlkFH8H68PRZiFMESKBP5ZTow@z>

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -10,70 +10,61 @@
> [...]
> +        buildPhase ? ":",
> +        addonInfo ? null,
> +        preInstall ? "",
> +        postInstall ? "",
> +        path ? lib.getName pluginName,
> +        ...
> +      }:
> +      {

Since none of the input attributes are ignored, all of the package metadata related input attributes should be referenced via `finalAttrs` so that there are overridable.

Unless there are attributes that should not be overrideable.
