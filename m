From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/stdenv/generic/setup.sh taints PATH with unexecutable binaries during cross build
Date: Sat, 15 Apr 2017 05:35:23 +0000
Message-ID: <21191.c294273786@nixpkgs.nixlore.dev>
In-Reply-To: <21191@nixpkgs.nixlore.dev>
References: <21191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21191#issuecomment-294273786
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper solution is to bite the bullet and only put `*nativeBuildInputs` on the path, whether cross compiling or not.

There currently a bunch of old shitty logic conditionally combining the native and and non-native ones; all that should go.

In my ghc-android branch I have some hacks for separate library paths too.
