From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20180627-beta -> 20190129-beta
Date: Sun, 20 Oct 2019 18:47:00 +0000
Message-ID: <70973.rc336791261@nixpkgs.nixlore.dev>
In-Reply-To: <70973.patch.f50fca7dc72f@nixpkgs.nixlore.dev>
References: <70973@nixpkgs.nixlore.dev> <70973.patch.f50fca7dc72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70973#discussion_r336791261
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -32,21 +40,47 @@ in stdenv.mkDerivation {
>    hardeningDisable = [ "format" ];
>    enableParallelBuilding = true;
>  
> -  patches = [ ./fix-20180627-beta.patch ];
> +  patchPhase =
> +    ''
> +      # MeshLab has ../vcglib hardcoded everywhere, so move the source dir

seems like a prepatch phase
