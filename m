From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Fri, 15 Sep 2017 13:07:12 +0000
Message-ID: <29305.rc139143501@nixpkgs.nixlore.dev>
In-Reply-To: <29305.rc138725645@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.rc138725645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r139143501
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  # was addressed in https://github.com/kivy/kivy/issues/5365
> +  patches = [
> +    ./setup.py.patch
> +  ];
> +
> +  buildInputs = with self; [
> +    pkgconfig
> +    cython

I am not confident that I understand the difference (see https://groups.google.com/forum/#!topic/nix-devel/Ad1b0RShe6k) and all other Python packages that I could find do in fact use `buildInputs` here, so I'm a bit wary to proceed with this tip. Feel free to correct me if you're sure about this behavior though.
