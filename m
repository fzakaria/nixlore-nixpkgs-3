From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc has a hidden run-time dependency on binutils
Date: Fri, 05 Jun 2015 18:48:32 +0000
Message-ID: <8192.c109395538@nixpkgs.nixlore.dev>
In-Reply-To: <8192@nixpkgs.nixlore.dev>
References: <8192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8192#issuecomment-109395538
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that it's that simple. I just don't know. Someone will have to try this and figure out whether it works or not. Maybe it's sufficient to patch the `$out/bin/ghc` script to add `binutils` to `$PATH` before executing the real `ghc` binary.
