From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Sun, 02 Mar 2014 11:51:31 +0000
Message-ID: <1434.c36452183@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-36452183
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you wouldn't rewrite the hash of the `sh` symlink, you'd leave it pointing to bootstrap-utils then it would be replaced by the currently building `bash`'s `sh` program during `make install`. You'd have to make the `glibc` and `bash` names the same length though.

I like this way better because `bash` should ideally be compiled against the same exact version of the library it will run against. Note that you'll have to fix the hashes in the other direction too, as `bash` will surely have self-references.
