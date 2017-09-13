From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Wed, 13 Sep 2017 19:04:23 +0000
Message-ID: <29305.rc138710819@nixpkgs.nixlore.dev>
In-Reply-To: <29305.rc138566329@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.rc138566329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r138710819
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    # canonical linux configuration the answer is probably opencv. SDL2 for
> +    # image provider qualifies as "canonical", though it is my impression that
> +    # ffpyplayer has wider and better format support."
> +    ];
> +
> +  propagatedBuildInputs = with self; [
> +    pillow
> +    pkgs.mtdev

This is a mistake; I thought that would be helpful, but the actual fix was found later (https://groups.google.com/forum/#!topic/nix-devel/CPQKpM3u1EY), and I never downgraded to non-propagated. Will fix.
