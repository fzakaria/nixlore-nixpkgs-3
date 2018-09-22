From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: init at 0.3.0
Date: Sat, 22 Sep 2018 22:43:19 +0000
Message-ID: <47195.rc219683858@nixpkgs.nixlore.dev>
In-Reply-To: <47195.patch.76fb7b683b07@nixpkgs.nixlore.dev>
References: <47195@nixpkgs.nixlore.dev> <47195.patch.76fb7b683b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47195#discussion_r219683858
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/desync/default.nix b/pkgs/applications/networking/sync/desync/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoPackage rec {
> +  name = "desync-${version}";
> +  version = "0.3.0";
> +  rev = "v${version}";
> +
> +  goPackagePath = "github.com/folbricht/desync";
> +
> +  src = fetchgit {

Please use `fetchFromGitHub` instead, see other examples in nixpkgs. It is our preferred method to fetch sources from Github.
