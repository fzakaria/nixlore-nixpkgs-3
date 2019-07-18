From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-from-tags: init at 1.1
Date: Thu, 18 Jul 2019 12:53:52 +0000
Message-ID: <61701.rc304899941@nixpkgs.nixlore.dev>
In-Reply-To: <61701.patch.cd032364b659@nixpkgs.nixlore.dev>
References: <61701@nixpkgs.nixlore.dev> <61701.patch.cd032364b659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61701#discussion_r304899941
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tree-from-tags/default.nix b/pkgs/applications/audio/tree-from-tags/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    gemdir  = ./.;
> +  };
> +in stdenv.mkDerivation {
> +  name = "tree-from-tags-${version}";
> +  src = fetchFromGitHub {
> +    owner  = "dbrock";
> +    repo   = "bongo";
> +    rev    = "3d246be1e8d14865f5253567ab8fee5d4e9c470c";

Is it possible to tie rev with version, to make it easier to bump.
