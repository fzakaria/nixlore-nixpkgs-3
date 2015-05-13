From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add isGNU and isClang attributes to cc-wrapper
Date: Wed, 13 May 2015 18:05:47 +0000
Message-ID: <7817.c101761411@nixpkgs.nixlore.dev>
In-Reply-To: <7817@nixpkgs.nixlore.dev>
References: <7817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7817#issuecomment-101761411
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I understand your concern now, the unwrapped compilers have had those attributes for a while now, that's how the original tests worked :)

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/3.6/clang/default.nix#L43-L47

The problem was that clang didn't have an isGNU attr (and vice versa).
