From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectlibre: init at 1.6.2
Date: Thu, 30 Mar 2017 13:26:16 +0000
Message-ID: <24466.rc108924739@nixpkgs.nixlore.dev>
In-Reply-To: <24466.patch.6d961c3b8ff2@nixpkgs.nixlore.dev>
References: <24466@nixpkgs.nixlore.dev> <24466.patch.6d961c3b8ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24466#discussion_r108924739
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/projectlibre/default.nix b/pkgs/applications/misc/projectlibre/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "projectlibre-${version}";
> +  version = "1.6.2";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/projectlibre/code";
> +    rev = "v${version}";

Maybe try something like `refs/tags/v${version}` instead
