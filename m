From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling haskell executables for Android
Date: Thu, 28 Feb 2019 00:01:00 +0000
Message-ID: <56493.c468080177@nixpkgs.nixlore.dev>
In-Reply-To: <56493@nixpkgs.nixlore.dev>
References: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493#issuecomment-468080177
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The background on this is that it worked before December, but then the NDK got updated and it broke some stuff. My suspicion is the NDK is doing some voodoo on the flags that is breaking things. The NDK used to use (gcc, bfd) but has now moved to (clang, bfd) and is planning to move to (clang, lld) after that. Ideally we could start using our own compilers and just use the ndk for libraries to avoid this brittleness. I would advise using either reflex-platform or Nixpkgs 18.09 for best results.

/cc @luigy
