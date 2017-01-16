From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Mon, 16 Jan 2017 16:08:22 +0000
Message-ID: <21243.rc96260452@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.b28d698dcbfc@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.b28d698dcbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96260452
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -80,7 +83,7 @@ in let
>    boot = import ../stdenv/booter.nix { inherit lib allPackages; };

If we do want all bootstraping stages to include the overlay unconditionally, we could instead "partially apply" overlays to all packages (3 lines above the `inherit lib nixpkgsFun;`, but I cannot comment there because unchanged).
