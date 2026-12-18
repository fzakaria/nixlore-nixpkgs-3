From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 16:14:10 +0000
Message-ID: <603606.rc4980016997@nixpkgs.nixlore.dev>
In-Reply-To: <603606.rc4979497735@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.rc4979497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4980016997
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218161410.V0IrYhZnMVWPRNOraBdeq9_1L__EFnKsBnb9N_Xhnsk@z>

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

how do you wanna do it?
