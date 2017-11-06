From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 20:20:11 +0000
Message-ID: <30882.c342273768@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-342273768
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sort of mentioned this to @bgamari on IRC, but let me reiterate here.

> Package maintainers have to split their `nativeBuildInputs` and `nativePropagatedBuildInputs` because of the minimum dependency for `buildPackages.stdenv.cc` in the first variable

1. The propagated variable is actually `propagatedNativeBuildInputs`.
2. `buildPackages.stdenv.cc` should always be a `depsBuildBuild` (that wouldn't be propagated).
3. Currently, there are very few uses of `buildPackages.stdenv.cc`, just what I and others recently added. They are all `nativeBuildInputs` as a stop-gap, it is fairly easy to grep and make them `depsBuildBuild` as I did.
