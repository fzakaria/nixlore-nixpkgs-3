From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klystrack: init at 1.7.6
Date: Sun, 21 Jul 2019 19:09:04 +0000
Message-ID: <65236.rc305631593@nixpkgs.nixlore.dev>
In-Reply-To: <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
References: <65236@nixpkgs.nixlore.dev> <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65236#discussion_r305631593
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/klystrack/default.nix b/pkgs/applications/audio/klystrack/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [
> +    SDL2.dev SDL2_image
> +  ];
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildPhase = ''
> +    make PREFIX=$out CFG=release

Suggestion:
`makeFlags = [ "PREFIX=${placeholder "out"}" "CFG=release" ];`
This enables to use preBuild and postBuild in overrides.
