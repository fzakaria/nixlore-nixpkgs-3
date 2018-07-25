From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 25 Jul 2018 10:06:34 +0000
Message-ID: <41340.c407703778@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-407703778
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the underlying problem of duplicated `-L` flags is still there, it's just that we workaround the problems happening with Haskell. It's being hacked around here for instance: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/inkscape/default.nix#L24
