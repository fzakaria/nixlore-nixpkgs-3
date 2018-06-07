From: "rened" <rened@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Thu, 07 Jun 2018 05:48:38 +0000
Message-ID: <41499.c395300672@nixpkgs.nixlore.dev>
In-Reply-To: <41499@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#issuecomment-395300672
X-GitHub-Login: rened
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 I simply had to disable `doCheck =true` in `llvm_6.overrideDerivation` - the llvm package has `doCheck = stdenv.isLinux && (!stdenv.isi686);`, so testing does not seem to be supported on darwin.

The build worked and julia starts!
