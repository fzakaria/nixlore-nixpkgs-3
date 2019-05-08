From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support patching nixpkgs
Date: Wed, 08 May 2019 18:22:29 +0000
Message-ID: <59990.rc282189673@nixpkgs.nixlore.dev>
In-Reply-To: <59990.patch.ea21757a7701@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev> <59990.patch.ea21757a7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990#discussion_r282189673
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/default.nix b/default.nix
> @@ -24,5 +24,29 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
> [...]
> +} @ argsWithPatches:
> +let
> +  unpatchedArgs = builtins.removeAttrs argsWithPatches [ "patches" ];
> +  bootstrapArgs = unpatchedArgs // { overlays = []; crossOverlays = []; };
> +
> +  unpatchedPkgs = impure unpatchedArgs;
> +  bootstrapPkgs = impure bootstrapArgs;
> +  patchedPkgs = import patchedNixpkgsDir unpatchedArgs;

This is using IFD, which seems especially dangerous for the entire Nixpkgs. Not necessarily disqualifying, but we should probably have some idea of what that means.
