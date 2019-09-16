From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 16 Sep 2019 17:39:34 +0000
Message-ID: <68193.c531880871@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#issuecomment-531880871
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I do not like the verbosity of C++ compared to Nix, this code has better handling of corner cases and error messages than the previous script. However, I would suggest to implement as much as possible in Nix, instead of C++, when possible.

I didn't do this because I was afraid of the performance cost.  I want the `diff <(nixos-option --all) <(nixos-option --all ...)` use case to be fast enough that it doesn't cause humans to context-switch while waiting for it.  It's already 10-14 seconds depending on the speed of the machine, which is already quite long for holding a human's undivided attention.
