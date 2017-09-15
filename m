From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Fri, 15 Sep 2017 13:11:41 +0000
Message-ID: <29305.rc139144457@nixpkgs.nixlore.dev>
In-Reply-To: <29305.rc138725827@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.rc138725827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r139144457
X-GitHub-Login: vanschelven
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

Regarding docutils: purely build time.

Regarding the rest: `setup.py` refuses to install without these packages present, but they are fundamentally optional and (in the case of kivygarden especially) it's undesirable to pollute the runtime environment too much with their presence. If someone e.g. want the `pygments` functionality at runtime, it's better to have them install this explicitly than to "pull in the world"

In short, I stand with the decision to have them be build time dependencies, but it's a bit of a judgement call.
