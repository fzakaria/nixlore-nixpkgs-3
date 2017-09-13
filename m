From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Wed, 13 Sep 2017 20:11:31 +0000
Message-ID: <29305.rc138725827@nixpkgs.nixlore.dev>
In-Reply-To: <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r138725827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  buildInputs = with self; [
> +    pkgconfig
> +    cython
> +
> +    kivygarden  # See https://github.com/kivy/kivy/issues/5367 suggestion I-2
> +    requests  # See https://github.com/kivy/kivy/issues/5367 suggestion I-3
> +    docutils # See https://github.com/kivy/kivy/issues/5367 question Q-5
> +    pygments # See https://github.com/kivy/kivy/issues/5367 question Q-6

Are these 4 only needed during build time? Or during runtime? If the latter -> `propagatedBuildInputs`
