From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lazarus: Unable to compile any program
Date: Sat, 12 Sep 2020 12:01:56 +0000
Message-ID: <48871.c691477533@nixpkgs.nixlore.dev>
In-Reply-To: <48871@nixpkgs.nixlore.dev>
References: <48871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48871#issuecomment-691477533
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a single quick read-through, I'm not sure whats going on, but I think the RPATH might not be set correctly.
Though if it *is* a matter of rpath, since the binary isn't a GC root specifying its deps, fixing the rpath will mean things will break again once something gets garbage collected (but I guess that's normal?).

I might be on a completely wrong track here though.

Edit: are you saying lazarus isnt propagating the LD_LIBRARY_PATH to binaries executed from it?
