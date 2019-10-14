From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 12:44:38 +0000
Message-ID: <71092.rc334463087@nixpkgs.nixlore.dev>
In-Reply-To: <71092.patch.d3913c84da98@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev> <71092.patch.d3913c84da98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#discussion_r334463087
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/arion/default.nix b/pkgs/applications/virtualization/arion/default.nix
> @@ -0,0 +1,26 @@
> +{ pkgs
> +, haskellPackages ? pkgs.haskellPackages
> +}:

Instead of taking `pkgs` as an argument here, could you only declare the things you need from `pkgs`?  That would make it more natural to use as a `callPackage`-style package.

I'm specifically thinking of things like `haskellPackages` (which you do declare), `haskell` (for `haskell.lib`, or even just the specific things you use from `haskell.lib`).
