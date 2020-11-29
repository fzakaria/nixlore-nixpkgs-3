From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trenchbroom: init at 2019.6
Date: Sun, 29 Nov 2020 04:34:06 +0000
Message-ID: <76607.rc532154021@nixpkgs.nixlore.dev>
In-Reply-To: <76607.patch.9a129f47430a@nixpkgs.nixlore.dev>
References: <76607@nixpkgs.nixlore.dev> <76607.patch.9a129f47430a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76607#discussion_r532154021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/trenchbroom/default.nix b/pkgs/applications/misc/trenchbroom/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    url = "https://github.com/kduske/TrenchBroom.git";
> +    deepClone = true;
> +    rev = "v${version}";
> +    sha256 = "1yx09jcz7psg4l9m89amhda30lrclzk74rfp8avbhkz9bypkqn95";
> +  };
> +
> +  buildInputs = [ mesa mesa_glu freeimage freetype pandoc wxGTK31 libX11 ];
> +  nativeBuildInputs = [ cmake git ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
If git is fetching some info about the repo please patch that.
