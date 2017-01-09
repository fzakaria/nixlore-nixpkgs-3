From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boo language fails to build on HEAD
Date: Mon, 09 Jan 2017 04:58:06 +0000
Message-ID: <16528.c271211483@nixpkgs.nixlore.dev>
In-Reply-To: <16528@nixpkgs.nixlore.dev>
References: <16528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16528#issuecomment-271211483
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cumber My first idea is to change the default `mono` package to `mono46` [here](https://github.com/NixOS/nixpkgs/blob/5b78b3ef4cc452142f8345e6bd77a2f43001eade/pkgs/top-level/all-packages.nix#L5246). I'm trying to figure out why it isn't already the default. [The commit](https://github.com/NixOS/nixpkgs/commit/3ddf76c00aaae64bb6fd384bd41763636618524f) that initialized `mono46` doesn't have any explanation. I can't find the commit that initialized `mono44`. If there's no reason not to change it, we should. 

Otherwise, I would say just change the boo `default.nix` to take `mono46` as an argument, as you suggested. 

@vrthra Could you fill us in on why `mono40` has always been the default `mono` package?
