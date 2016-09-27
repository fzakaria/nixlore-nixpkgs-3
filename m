From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganize gnome package set
Date: Tue, 27 Sep 2016 16:48:02 +0000
Message-ID: <18952.c249924883@nixpkgs.nixlore.dev>
In-Reply-To: <18952@nixpkgs.nixlore.dev>
References: <18952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18952#issuecomment-249924883
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat relevant. Gnome provides Python bindings for quite some packages. Currently these are (indirectly) available via `all-packages.nix`. I think the functions building those derivations should be _called_ from `python-packages.nix` since that way we can guarantee the same version of the interpreter is used.
