From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olive-editor: init at 0.0.1
Date: Tue, 19 Mar 2019 20:14:11 +0000
Message-ID: <57867.rc267077368@nixpkgs.nixlore.dev>
In-Reply-To: <57867.patch.30b46d0f8dc1@nixpkgs.nixlore.dev>
References: <57867@nixpkgs.nixlore.dev> <57867.patch.30b46d0f8dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57867#discussion_r267077368
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, which, qt5, frei0r, opencolorio, ffmpeg-full  }:

```suggestion
{ stdenv, fetchFromGitHub, pkgconfig, which, qmake, frei0r, opencolorio, ffmpeg-full  }:
```

All of `qt5` attributes are in scope so you can use them as an argument.
You should add the other ones aside from `qtbase`.
