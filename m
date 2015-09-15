From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Tue, 15 Sep 2015 23:48:08 +0000
Message-ID: <9809.c140582386@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-140582386
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #2208 for the kind of errors that it fixes. Without `-L/usr/lib` the very first 'configure' check that runs after stdenv stage 3 is built (I believe it's perl?) breaks, saying that the compiler can't produce executables because it can't find `-lSystem`.

I'm afraid I don't have time at the moment to go back to master and rebuild from scratch to give you a specific error. I've already spent way too much time fixing this recently, and I've had to hack in a bunch of other fixes for 10.11 and Xcode 7 just to get to the point of being able to produce a stage 3 stdenv in the first place. They're in my darwin branch on my nixpkgs fork, if you're curious. (I haven't opened a pull request for them as they're just expedient hacks and will need some work from someone more knowledgeable about Nix than I before they're ready to be committed.)

Here are the contents of the 10.11 SDK /usr/lib: https://gist.github.com/dhess/b3a4efed3a2e3c1c042e

As you can see from the listing, libSystem.dylib has been replaced by a `.tdb` file, which contains some textual information about the dylib and its path, but not the modules. This is why the ldflags are needed to point at the actual dylib and Framework locations.
