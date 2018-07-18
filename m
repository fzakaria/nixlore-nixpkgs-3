From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Wed, 18 Jul 2018 15:30:40 +0000
Message-ID: <43498.c405973169@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405973169
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If just plain strictDeps = false causes inappropriate things to happen then the bug is in stdenv, not Haskell infra.

```strictDeps = false``` alone causes every flag to be listed twice. Setting ```strictDeps = true``` would fix the ARG_MAX problem because we would just have less total args (although other things in Haskell like proposed by @angerman & @peti could also fix the ARG_MAX issue).

The reason ```strictDeps = false``` causes doubled flags is a consequence of the new cross compilation infrastructure. I think only @ericson2314 understands 100% what all is going on but you can see some of how it works in setup.sh: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L497-L506. It's meant to maintain compatibility with some old cross unfriendly things that are still extensively used in Nixpkgs (most common is listing build tools in buildInputs instead of nativeBuildInputs - but apparently there are also other things that ```strictDeps = true``` will break.
