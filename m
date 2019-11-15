From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: init at 0.1.10
Date: Fri, 15 Nov 2019 20:41:15 +0000
Message-ID: <72886.rc347002753@nixpkgs.nixlore.dev>
In-Reply-To: <72886.rc346998585@nixpkgs.nixlore.dev>
References: <72886@nixpkgs.nixlore.dev> <72886.rc346998585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72886#discussion_r347002753
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # Simple test and complex test with LaTeX
> +  checkPhase = ''
> +    for scene in SquareToCircle OpeningManimExample
> +    do
> +      python3 manim.py example_scenes.py $scene -l
> +      tail -n 20 files/Tex/*.log  # Print potential LaTeX erorrs
> +      ${file}/bin/file videos/example_scenes/480p15/$scene.mp4 \
> +        | tee | grep -F "ISO Media, MP4 Base Media v1 [IS0 14496-12:2003]"

I don't but then the output of `file` appears in the build log.
That's useful to see when it fails.
