From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sat, 14 Jul 2018 20:42:56 +0000
Message-ID: <36842.c405048686@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-405048686
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc as I mentioned, this set of change requirements _is_ a permanent veto.

Rewriting in Python might be a good idea, even if Bash is still better than Perl (we do use Bash for wrappers even if they have Perl somewhere in the closure).

But:
* Putting tests near the packages is not always a thing that can be defined.
* GUI apps require launching an X session; so that it always duplicated functionality.
* A full-VM NixOS test takes around a minute to start even if it just runs `hello`

If we want to avoid duplicating functionality, we need a NixOS profile (an empty one) that can be launched in Nix sandbox on non-NixOS Linux with full-sandboxing Nix in 3 seconds or less. Then we will add Xdummy etc. and get NixOS test that are usable for testing applications in minimal environment, not just to test the complicated and expensive NixOS features.
