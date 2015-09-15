From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Tue, 15 Sep 2015 22:16:10 +0000
Message-ID: <9809.c140561791@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-140561791
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's finding the 10.11 SDK correctly. Here are some relevant environment variables from a nix-shell:

<pre>
NIX_LDFLAGS_AFTER= -L/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk/usr/lib -L/usr/lib -F/Library/Frameworks -F/System/Library/Frameworks
SDKROOT=/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk
NIX_CFLAGS_COMPILE= --sysroot=/var/empty -idirafter /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk/usr/include -F/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk/System/Library/Frameworks -Wno-multichar -Wno-deprecated-declarations -isystem /nix/store/bzslh5v1pq5wbj22a31j1cachqpjkwzl-libc++-3.7.0/include
</pre>

(Note that I added the `/usr/lib` and Frameworks bits to `NIX_LDFLAGS_AFTER` in my fork.)
