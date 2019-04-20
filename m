From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-ignore: 0.2.0 -> 1.0.0
Date: Sat, 20 Apr 2019 11:12:26 +0000
Message-ID: <59889.c485094531@nixpkgs.nixlore.dev>
In-Reply-To: <59889@nixpkgs.nixlore.dev>
References: <59889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59889#issuecomment-485094531
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split outputs may be useful e.g. when referencing a package somewhere else (e.g. in a script) where you don't need `man` pages. In such a case you have a lower closure size and less to download. A more detailed explanation can be found in [the Nix manual](https://nixos.org/nix/manual/#ssec-derivation).

It's actually a pretty common convention for packages (just grep for `$man` or `outputs = [ "out" "man"` for instance).
