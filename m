From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vndr: init at 20161110-cf8678f
Date: Thu, 10 Nov 2016 21:17:21 +0000
Message-ID: <20318.rc87487284@nixpkgs.nixlore.dev>
In-Reply-To: <20318.patch.f4bed1e06ebf@nixpkgs.nixlore.dev>
References: <20318@nixpkgs.nixlore.dev> <20318.patch.f4bed1e06ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20318#discussion_r87487284
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vndr/default.nix b/pkgs/development/tools/vndr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildGoPackage rec {
> +  name = "vndr-${version}";
> +  version = "20161110-${lib.strings.substring 0 7 rev}";
> +  rev = "cf8678fba5591fbacc4dafab1a22d64f6c603c20";
> +
> +  goPackagePath = "github.com/LK4D4/vndr";
> +
> +  src = fetchgit {

Please use `fetchFromGitHub`
