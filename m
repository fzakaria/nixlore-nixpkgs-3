From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Mon, 13 Nov 2017 19:58:22 +0000
Message-ID: <30552.rc150648473@nixpkgs.nixlore.dev>
In-Reply-To: <30552.rc150601952@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.rc150601952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r150648473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --subst-var-by 'sc2path' '${sc2-headless}'
> +  '';
> +
> +  propagatedBuildInputs = [
> +    absl-py
> +    enum34
> +    future
> +    mock

Their setup.py lists mock as an `install_requires` instead of a `tests_requires` [0]. They use it in a file that is part of their `lib` package. I suspect that it is a test that was just misplaced but it is where it is.

[0] https://github.com/deepmind/pysc2/blob/master/setup.py#L64
[1] https://github.com/deepmind/pysc2/blob/master/pysc2/lib/stopwatch_test.py
