From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Sat, 07 Nov 2015 10:20:39 +0000
Message-ID: <10834.c154688847@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154688847
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it's actually more complicated. Apparently, on some shells `which` is a _builtin command_ and for others it is a binary on the PATH (OSX notably).
What's weird is that this divergence also appears in the Linux ecosystem: some of my colleagues with `bash` on NixOS have it as a builtin command, and for others with `bash` on Ubuntu it's a regular binary.

The problem is that I suppose `nix-shell` is unable to ensure that kind of thing? (I.e by default deprive a pure shell of this kind of constructs, to be sure they are listed in the dependencies of the derivation)
