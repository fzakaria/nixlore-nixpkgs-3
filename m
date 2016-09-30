From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang link time optimization not working on OSX
Date: Fri, 30 Sep 2016 19:05:35 +0000
Message-ID: <19098.c250827068@nixpkgs.nixlore.dev>
In-Reply-To: <19098@nixpkgs.nixlore.dev>
References: <19098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19098#issuecomment-250827068
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you'll want to take the cctools-port expression and make sure to pass `--enable-lto-support` in its `configureFlags`. Unfortunately modifying that expression is painful because it'll cause you to rebootstrap your entire `stdenv`, so I'd probably duplicate the file, import the new file under a different name, then tinker with the build flags until you get it working. Then comes the fun of trying to get it integrated with the bootstrap, which may or may not be straightforward.

Also keep in mind that both darwin and linux use cctools-port, so please make sure the linux build still works (or call out that you can't and see if you can get someone else to test it)
