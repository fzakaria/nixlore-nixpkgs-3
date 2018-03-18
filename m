From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Sun, 18 Mar 2018 21:50:06 +0000
Message-ID: <37141.c374052788@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-374052788
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix it now. When I tested this originally, I just built `python.override{x11Support=true;}` instead of `python.withPackages(ps: [ps.tkinter])`. Sorry for that. The solitaire game `nix-build -A pysolfc && ./result/bin/pysol`, which depends on tkinter also runs fine now.
