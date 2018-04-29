From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to resolve recursive library/test dependencies in Haskell?
Date: Sun, 29 Apr 2018 09:44:34 +0000
Message-ID: <34110.c385238966@nixpkgs.nixlore.dev>
In-Reply-To: <34110@nixpkgs.nixlore.dev>
References: <34110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34110#issuecomment-385238966
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pass the `lib` build a version of `test-util` that has its test suite disabled, i.e.

    lib = callPackage ./lib.nix { test-util = dontCheck self.test-util; };
    test-util = callPackage ./test-util.nix { };

This will use an untested version of `test-util` to build a tested `lib`, and then that version will be used to build a tested `test-util`.
