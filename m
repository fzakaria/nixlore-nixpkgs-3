From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: init at 0.1.10
Date: Fri, 15 Nov 2019 20:31:48 +0000
Message-ID: <72886.rc346999665@nixpkgs.nixlore.dev>
In-Reply-To: <72886.patch.c6960f41c9f7@nixpkgs.nixlore.dev>
References: <72886@nixpkgs.nixlore.dev> <72886.patch.c6960f41c9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72886#discussion_r346999665
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pydub
> +
> +    cairo sox ffmpeg xdg_utils
> +  ];
> +
> +  # Test with texlive to see whether it works but don't propagate
> +  # because it's huge and optional
> +  checkInputs = [ cairo sox ffmpeg xdg_utils texLive ];

Since you only use texlive for testing, then, maybe, just receive `texlive`
```suggestion
  checkInputs = [ cairo sox ffmpeg xdg_utils texlive.combined.scheme-full; ];
```
