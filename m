From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init; nixos/river-classic: river -> river-classic
Date: Sun, 27 Dec 2026 18:44:18 +0000
Message-ID: <602184.rc5067889548@nixpkgs.nixlore.dev>
In-Reply-To: <602184.patch.4008240a8697@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev> <602184.patch.4008240a8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184#discussion_r5067889548
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
> @@ -6,98 +6,79 @@
> [...]
> +in
> +{
> +  options.programs.river = {
> +    enable = lib.mkEnableOption "River, a non-monolithic Wayland compositor";
> +
> +    package = lib.mkPackageOption pkgs "river" { };
> +
> +    # TODO: verify an error is raised if no window manager is provided

I think I'd ideally like to see error checking included in the first release. River is nonstandard compared to the other off the shelf windowing solutions, and needing to make a decision about the window manager should be surfaced to new users instead of just being a part of the lore.
