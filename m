From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat termdown at 1.11.0
Date: Thu, 02 Mar 2017 21:48:57 +0000
Message-ID: <23403.rc104038341@nixpkgs.nixlore.dev>
In-Reply-To: <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
References: <23403@nixpkgs.nixlore.dev> <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23403#discussion_r104038341
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +with stdenv.lib;
> +
> +buildPythonApplication rec {
> +
> +  name    = "termdown-${version}";
> +  version = "1.11.0";
> +
> +  src = pkgs.fetchFromGitHub {

Shouldn't need src = pkgs.fetchFromGitHub, can simply be src = fetchFromGitHub
