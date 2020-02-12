From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mailman-web: prevent error from crashing eval
Date: Wed, 12 Feb 2020 08:16:54 +0000
Message-ID: <79869.c585085150@nixpkgs.nixlore.dev>
In-Reply-To: <79869@nixpkgs.nixlore.dev>
References: <79869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79869#issuecomment-585085150
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, I actually reproduced the `disabled` implementation for that.

Anyway, if your pattern is better and nicer to the evaluation, it should probably be used everywhere I used mine in 2711c7477db765cabb0cad506bfb1b6f3b1e0fc2:

- `pkgs/development/python-modules/django-compat/default.nix`
- `pkgs/development/python-modules/mezzanine/default.nix`
- `servers/mail/mailman/web.nix`
