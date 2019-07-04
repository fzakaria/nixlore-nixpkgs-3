From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-editor: init at R19
Date: Thu, 04 Jul 2019 09:10:35 +0000
Message-ID: <63792.rc300304927@nixpkgs.nixlore.dev>
In-Reply-To: <63792.rc300302518@nixpkgs.nixlore.dev>
References: <63792@nixpkgs.nixlore.dev> <63792.rc300302518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63792#discussion_r300304927
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/editor.nix b/pkgs/development/libraries/vapoursynth/editor.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = stdenv.lib.toLower version;
> +    sha256 = "1zlaynkkvizf128ln50yvzz3b764f5a0yryp6993s9fkwa7djb6n";
> +  };
> +
> +  nativeBuildInputs = [ qmake makeWrapper ];
> +  buildInputs = [ qtbase vapoursynth qtwebsockets ];
> +
> +  preConfigure = "cd pro";

This doesn't work since it accesses files below the `pro/` folder while compiling.
