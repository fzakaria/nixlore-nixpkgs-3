From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipsak: build with gcc 4.8
Date: Thu, 14 Apr 2016 20:43:40 +0000
Message-ID: <14699.c210140827@nixpkgs.nixlore.dev>
In-Reply-To: <14699@nixpkgs.nixlore.dev>
References: <14699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14699#issuecomment-210140827
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably better to do this by passing `stdenv = overrideCC stdenv gcc48` to `callPackage` in `all-packages.nix`. Also it'd be good to know the reason why this is necessary (and whether you tried simpler methods, such as specifying a different `-std=` or codegen flag such as `-fgnu89-inline`, using a different cc is a heavy hammer after all).
