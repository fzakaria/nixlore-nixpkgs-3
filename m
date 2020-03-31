From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberio: init at unstable-2019-12-11
Date: Tue, 31 Mar 2020 15:39:21 +0000
Message-ID: <82259.rc401014668@nixpkgs.nixlore.dev>
In-Reply-To: <82259.patch.75c90d3fc7a4@nixpkgs.nixlore.dev>
References: <82259@nixpkgs.nixlore.dev> <82259.patch.75c90d3fc7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82259#discussion_r401014668
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liberio/default.nix b/pkgs/development/libraries/liberio/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +, systemd
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {

Technically the `rec` isn't necessary here, but this isn't worth doing a full review -> change -> re-review iteration for.
