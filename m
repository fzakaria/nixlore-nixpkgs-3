From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Tue, 04 Sep 2018 22:32:56 +0000
Message-ID: <36187.c418539259@nixpkgs.nixlore.dev>
In-Reply-To: <36187@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#issuecomment-418539259
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv` is not like the other packages.
 - `buildPackages.stdenv.cc` is usually `buildPackages.buildPackages.gcc`
 - `buildPackages.stdenv.shell` is usually `buildPackages.buildPackages.bash`
 - `stdenv.cc` is usually `buildPackages.cc`
 - `stdenv.shell` is usually `buildPackages.bash`
 - `targetPackages.stdenv.cc` is usually `gcc`
 - `targetPackages.stdenv.shell` is usually `bash`

But referring the successive (rather than previous) stages as in `targetPackages.stdenv.shell` is rarely a good idea. The simplest reason is that many stages could be bootstrapped from the same previous stage in principle, so there ought not to be a canonical next stage.
