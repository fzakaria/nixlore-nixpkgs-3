From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-editor: init at R19
Date: Thu, 04 Jul 2019 09:05:16 +0000
Message-ID: <63792.rc300302518@nixpkgs.nixlore.dev>
In-Reply-To: <63792.patch.4d5b0dbe912b@nixpkgs.nixlore.dev>
References: <63792@nixpkgs.nixlore.dev> <63792.patch.4d5b0dbe912b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63792#discussion_r300302518
X-GitHub-Login: teto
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

better use `sourceRoot = "pro";` so that one can override preConfigure later.
