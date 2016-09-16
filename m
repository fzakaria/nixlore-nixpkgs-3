From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemtap: init at 51b7ca
Date: Fri, 16 Sep 2016 12:22:31 +0000
Message-ID: <18658.rc79157870@nixpkgs.nixlore.dev>
In-Reply-To: <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
References: <18658@nixpkgs.nixlore.dev> <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18658#discussion_r79157870
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +let
> +  ## fetchgit info
> +  url = git://sourceware.org/git/systemtap.git;
> +  rev = "51b7cae3023adf137081059c7cc44a13f652ba4c";
> +  sha256 = "18m3lf11r99f4yr1m172548lghc0i22zqbys1fwlwakbczz0a2lz";
> +
> +  inherit (linuxPackages) kernel;
> +  version = kernel.stdenv.lib.substring 0 6 rev;

Version strings should satisfy `new > old`. The guidelines now recommend using the commit date in ISO 8601 format.
