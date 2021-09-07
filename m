From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs implicit global configuration file is an hidden source of non reproducibility
Date: Tue, 07 Sep 2021 22:01:33 +0000
Message-ID: <62513.c914656519@nixpkgs.nixlore.dev>
In-Reply-To: <62513@nixpkgs.nixlore.dev>
References: <62513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62513#issuecomment-914656519
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a documented way of getting a pure evaluation, even when not using flakes. It looks like flakes currently does execute `impure.nix`, depending on the flake evaluation machinery to ensure that it is in fact pure; which I suspect doesn't work with flake-compat.

This could just be importing `pkgs/top-level` (if that was documented, and guaranteed to keep working). I'd prefer it *not* be passing `{config = {}; overlays = [];}` as it seems likely that the set of things needing to be passed could increase in the future.
