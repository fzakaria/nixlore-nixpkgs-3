From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-OpenGL for Android
Date: Sun, 24 Feb 2019 02:13:16 +0000
Message-ID: <56121.c466726532@nixpkgs.nixlore.dev>
In-Reply-To: <56121@nixpkgs.nixlore.dev>
References: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121#issuecomment-466726532
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#56156 has a fix at #56272 but now this is blocked by #56274 (`perl`). Although I am not sure why this should build depend on essentially `pkgsCross.aarch64-android-prebuilt.perl`: Presumably the perl is pulled in via the cross-compiling ghc, but wouldn’t a cross-compiling ghc not simply use the normal `perl`?
