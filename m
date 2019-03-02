From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling haskell executables for Android
Date: Sat, 02 Mar 2019 16:03:23 +0000
Message-ID: <56493.c468933439@nixpkgs.nixlore.dev>
In-Reply-To: <56493@nixpkgs.nixlore.dev>
References: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493#issuecomment-468933439
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed,
```
nix-build -A pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc843.hello
```
works on  `release-18.09`. Great! I wonder if I can manage to backport the fixes from  #56197 onto that branch, so that I can also do
```
nix-build -A pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc843.SDL
```

… not trivially. Guess I just have to wait for all the starts to align on `master` again :-)
