From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 15:31:49 +0000
Message-ID: <603606.rc4979497735@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4979497735
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218153149.2S4pfoaVR557D-KuhdR7WTABiqgo1wTUCjEGqZv3EHY@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,360 @@
> [...]
> -  inherit (opencode)
> -    version
> -    src
> -    bunDeps
> -    ;
> +  # These values are pinned in packages/desktop/crates/terminal/build_support.rs and build.rs.
> +  # They are duplicated here because the upstream source is fetched as a fixed-output derivation.
> +  ghosttyVersion = "1.4.0-main+83fb956";

could we automate this update with an update script?
