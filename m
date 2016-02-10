From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: embedded libsnappyjava.so has unresolvable dynamic link to libstdc++.so
Date: Wed, 10 Feb 2016 19:13:01 +0000
Message-ID: <12897.c182535016@nixpkgs.nixlore.dev>
In-Reply-To: <12897@nixpkgs.nixlore.dev>
References: <12897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12897#issuecomment-182535016
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems reasonable to add stdenv.cc.cc/lib and stdenv.libc to ld library
path of the service in that case.
On Wed, Feb 10, 2016 at 10:44 AM Eric Litak notifications@github.com
wrote:

> Unfortunately, that fix doesn't address the problem, since the .so in
> question is inside a .jar and extracted conditionally(?) at runtime:
> 
> ./UniFi/lib/snappy-java-1.0.5.jar:
> org/xerial/snappy/native/Linux/amd64/libsnappyjava.so
> ./UniFi/lib/snappy-java-1.0.5.jar:
> org/xerial/snappy/native/Linux/arm/libsnappyjava.so
> ./UniFi/lib/snappy-java-1.0.5.jar:
> org/xerial/snappy/native/Linux/armhf/libsnappyjava.so
> ./UniFi/lib/snappy-java-1.0.5.jar:
> org/xerial/snappy/native/Linux/i386/libsnappyjava.so
> ./UniFi/lib/snappy-java-1.0.5.jar:
> org/xerial/snappy/native/OpenBSD/amd64/libsnappyjava.so
> ./UniFi/lib/snappy-java-1.0.5.jar:
> org/xerial/snappy/native/OpenBSD/i386/libsnappyjava.so
> 
> Reconstructing the jar files seems tedious and error-prone. It's also
> impossible in cases where a signed jar is used (not here, but possibly in
> the future), I think?
> 
> Probably wrapping the java invocation in the service file is the way to
> go, as it should accommodate more unpleasant surprises possibly to come in
> the future. I'm not familiar enough to work out the exact way to do it.
> LD_LIBRARY_PATH may be appropriate, but I don't know how, at runtime, to
> get the nix-store path that contains the proper libstdc++.so.6 (hence my
> use of the system-wide lib dir). Is that even possible and safe? Seems like
> libstdc++ must be part of the unifi's buildInputs since the manager will
> need to track the store path as a dependency.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/12897#issuecomment-182524863.
