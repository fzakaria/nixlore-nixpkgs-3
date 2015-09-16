From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Wed, 16 Sep 2015 01:09:17 +0000
Message-ID: <9809.c140591447@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-140591447
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had no problems linking with the Xcode 7 command-line clang, so either it knows about the `.tdb` files in the SDK or it just looks in the system default areas. But even llvm-3.7 clang (released early September) doesn't know how to handle the .tdb files, so unless there's a 3.7.1 with support for them very soon, it seems pretty clear that Nix won't be able to use the SDK as a source for dylibs or Frameworks on 10.11.
