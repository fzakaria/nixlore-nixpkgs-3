From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env --install elinks fails with attribute 'fromTOML' missing
Date: Sat, 11 Jan 2020 23:39:12 +0000
Message-ID: <77486.c573364485@nixpkgs.nixlore.dev>
In-Reply-To: <77486@nixpkgs.nixlore.dev>
References: <77486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77486#issuecomment-573364485
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added an IFD based fallback for older nix versions that do not have `fromTOML`. https://github.com/NixOS/nixpkgs/pull/77538

@romanofski Only tangentially related, but using `nix-env --install` is _very_ inefficient as it has to evaluate all top-level derivations. Use `nix-env --install --attr` (`nix-env -iA`) instead to select the attribute, then you'll only eval what you need.
