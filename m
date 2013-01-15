From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: check virtualenv behaviour
Date: Tue, 15 Jan 2013 18:56:47 +0000
Message-ID: <62.c12283039@nixpkgs.nixlore.dev>
In-Reply-To: <62@nixpkgs.nixlore.dev>
References: <62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62#issuecomment-12283039
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--no-site-packages` removes only the anyway empty `site-packages` of the python store path and therefore has no real effect, basically `virtualenv` always behaves as if run with `--no-site-packages` on non-nix systems.

`--distribute` correctly includes `distribute` instead of `setuptools`.

`pip` and `easy_install` and sourcing `activate` (with zsh) work.
