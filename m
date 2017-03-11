From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: added switches for optional dependences
Date: Sat, 11 Mar 2017 12:53:53 +0000
Message-ID: <23730.c285864874@nixpkgs.nixlore.dev>
In-Reply-To: <23730@nixpkgs.nixlore.dev>
References: <23730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23730#issuecomment-285864874
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `nix-shell -p clementine` tries to shell into the `clementine` package, which still comes from your system profile.

You probably wanted `nix-shell -p nox ...` to shell into the nox package, where you can run e.g. `nox-review wip` in a nixpkgs checkout, to audit uncommited changes.
