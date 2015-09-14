From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 3.7
Date: Mon, 14 Sep 2015 01:36:35 +0000
Message-ID: <9815.c139937654@nixpkgs.nixlore.dev>
In-Reply-To: <9815@nixpkgs.nixlore.dev>
References: <9815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9815#issuecomment-139937654
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my small patch applied to efab778, LLVM 3.7 builds on OS X 10.11.

I still cannot get a working compiler in the Nix environment when bootstrapping with Xcode 7's command-line tools, but that is a separate issue, one related to the options passed to stdenv's `ld` and similar to what was seen previously in #2208, but that problem occurs whether you use LLVM 3.6 or LLVM 3.7. (I will file a separate issue once I've gotten to the bottom of it.) Therefore, I believe that it's unrelated to this pull request and I'm reasonably confident that, once this other problem is resolved, the LLVM 3.7 built by this pull request will work correctly.

(In fact, by opening a nix-shell and hacking the NIX_CFLAGS_COMPILE variable, I can produce a working "Hello, world" executable with clang 3.7.)
