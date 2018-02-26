From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 22:13:59 +0000
Message-ID: <35543.c368669888@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368669888
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a tool needs a native version of itself, like guile, you want `depsBuildBuild` so you don't rebuild twice.

Err I dunno about guile, but to build a `build != host == target` GCC or GHC, you absolutely do need to build twice. You need the `depsBuildBuild` GCC for built-on-the-fly build tools, the `nativeBuildInputs`/`stdenv.cc` GCC for building the compiler and building the runtime. With a `build != host != target` GCC you'd need *three* different GCCs cause those pesky runtime libs.
