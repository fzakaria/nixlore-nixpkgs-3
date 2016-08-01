From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qt57: add darwin support + add new modules
Date: Mon, 01 Aug 2016 20:53:47 +0000
Message-ID: <17328.c236704499@nixpkgs.nixlore.dev>
In-Reply-To: <17328@nixpkgs.nixlore.dev>
References: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328#issuecomment-236704499
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I understand from reading the above is that propagatedBuildInputs is used to specify the packages retained as runtime dependencies.

That is not true. Runtime dependencies are determined by Nix automatically at the end of a build by searching the output for store paths. Runtime dependencies can come from any of the build inputs, whether propagated or not. When cross-compiling, they cannot come from anything `native`, because those dependencies come from the build system. 

The difference between `buildInputs` and `propagatedBuildInputs` is the following
- everything in `buildInputs` it is included in the build environment for this package
- everything in `propagatedBuildInputs` is included in the build environment for the package _and_ in the build environment for every package that depends on this one.
