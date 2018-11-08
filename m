From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wownero: init at 0.4.0.0
Date: Thu, 08 Nov 2018 07:35:42 +0000
Message-ID: <49138.rc231786568@nixpkgs.nixlore.dev>
In-Reply-To: <49138.patch.931ebbc77a45@nixpkgs.nixlore.dev>
References: <49138@nixpkgs.nixlore.dev> <49138.patch.931ebbc77a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49138#discussion_r231786568
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/wownero.nix b/pkgs/applications/altcoins/wownero.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "wownero-${version}";
> +
> +  version = "0.3.1.3";
> +  src = fetchgit {

please use `fetchFromGitHub` instead of `fetchgit`
