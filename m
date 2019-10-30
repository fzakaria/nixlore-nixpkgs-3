From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20180627-beta -> 20190129-beta
Date: Wed, 30 Oct 2019 12:04:57 +0000
Message-ID: <70973.rc340574958@nixpkgs.nixlore.dev>
In-Reply-To: <70973.rc336791261@nixpkgs.nixlore.dev>
References: <70973@nixpkgs.nixlore.dev> <70973.rc336791261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70973#discussion_r340574958
X-GitHub-Login: nh2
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

Yes, works. I've switched.
