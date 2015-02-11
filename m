From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS fails during nixos-install in Virtualbox
Date: Wed, 11 Feb 2015 06:34:43 +0000
Message-ID: <6066.c73839522@nixpkgs.nixlore.dev>
In-Reply-To: <6066@nixpkgs.nixlore.dev>
References: <6066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6066#issuecomment-73839522
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symptom is similar to https://github.com/NixOS/nixpkgs/issues/5337 . But that should be fixed, so I don't know what's going on here.

You could see if `nix-prefetch-url mirror://gnu/binutils/binutils-2.23.1.tar.bz2` works, but I don't really expect it to.

Thinking toward a workaround: What nixpkgs git revision are you using? In theory a compiled `binutils` should be available from hydra, so the installer shouldn't be building it. But if your nixpkgs is too old (hydra has limited space) or too new (see hydra status at http://hydra.nixos.org/jobset/nixpkgs/trunk) they won't be available.
