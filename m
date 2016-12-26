From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Mon, 26 Dec 2016 21:23:28 +0000
Message-ID: <20579.c269242684@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-269242684
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's definitely a possible approach. I did try it for most of a day before settling on the chroot strategy, and wasn't able to make it work.

After the dynamic linker is fixed, you'll discover that there are other things it hardcodes, many of them not in ways that patchelf can find. To catch them all you need to use it to compile and run libraries and executables in C++ and Java. Before I did my rewrite of the package, it was successfully building a bazel which could not be used to build anything else.

The general thing to keep in mind is that any time you point Bazel or its bootstrap process to something, make sure it's in the location that it will be forever, even later on at runtime. So, don't put things at temporary locations just to get Bazel built.

I'm afraid I don't have a Nix-Darwin install, so I can't help with that error specifically.
