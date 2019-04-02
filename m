From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MinGW-W64 cross-compilation bug roundup
Date: Tue, 02 Apr 2019 08:56:11 +0000
Message-ID: <24984.c478906321@nixpkgs.nixlore.dev>
In-Reply-To: <24984@nixpkgs.nixlore.dev>
References: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-478906321
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tex, I've tried to get this working for us. About half a year ago in a bid to cross compile `rocksdb`, with the nixpkgs setup at that point, and I think @Ericson2314 agrees with me here, it would require to actually split gcc into various packages and take it apart. That would also solve some of the static gcc parts.

While I *did* manage to mutilate a nixpkgs configuration bad enough to have a gcc with winpthreads, I ended giving up on it as I could not produce a `rocksdb` with it that was sufficiently similar in behaviour to the one built with the microsoft toolchain. Thus we ended up with a rocksdb binary blob for windows. 

If you dig deeper into the whole threading situation with ming32 and c++, it's not pretty. I'm thankful we haven't run into any other annoying c++ code, and thus did not have to revive the need.
