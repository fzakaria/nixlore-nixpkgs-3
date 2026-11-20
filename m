From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Fri, 20 Nov 2026 17:19:32 +0000
Message-ID: <589125.rc4645504886@nixpkgs.nixlore.dev>
In-Reply-To: <589125.patch.62cf95a44ce6@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev> <589125.patch.62cf95a44ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#discussion_r4645504886
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120171932.epKyBrih7rLwPcXRLnV3ynEMMgoOWaXjqUInn8hUPcI@z>

> diff --git a/pkgs/by-name/t3/t3code/capture-helper.nix b/pkgs/by-name/t3/t3code/capture-helper.nix
> @@ -0,0 +1,47 @@
> [...]
> +  wayland,
> +  dbus,
> +  backend,
> +  src,
> +  version,
> +}:
> +
> +rustPlatform.buildRustPackage {

think we could gate the rust helper, it's only needed on kde/hyprland afaict? 

also, might be easier to get the update merged if we split this packaging change into another pr? (0.1.8 already required this helper i think)
