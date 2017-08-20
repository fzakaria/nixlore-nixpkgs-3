From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 20 Aug 2017 16:27:52 +0000
Message-ID: <26805.c323595927@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-323595927
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 After a fast catch-up on the compare diff between `cross-elegant` and `cross-elegant-old` on `obsidiansystems:nixpkgs`, let me try a short summary of my understanding:
- By adding `preNativeInputs` we have a parameter to define the buildsystem's cc and binutils
- By adding `__targetInputs` we have a parameter to separate true target dependencies from true host dependencies

I couldn't checkout the branch to make some tests, due to vacation time ;) However, am i missing the separation of `hostPlatform` and `targetPlatform` inside `stdenv/cross/default.nix` or is this done with clear separation of cross-compilation concerns per package with `preNativeBuildInputs` and `__targetInputs`?
