From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Mon, 24 May 2021 15:05:44 +0000
Message-ID: <23018.c847105193@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-847105193
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with using an exec helper in the shebang is that it doesn't work when third-party programs generate their own shebangs and expect it to be a valid path.

This is especially troublesome when you try to use Nix with python + pip - since pip will generate shebangs for binaries you install based on `sys.executable`. A lot of Python-code out there assumes that `sys.executable` is a valid path - meaning we can't inject our exec helper into this variable. The alternative would be to patch pip itself.

I did some digging here: https://github.com/NixOS/nixpkgs/issues/123067.

It seems to me like the most most "polymorphic" solution here is to use a compiled binary rather than a script in the shebang.
