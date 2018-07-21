From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce isBootstrap for conditionals
Date: Sat, 21 Jul 2018 21:12:41 +0000
Message-ID: <43439.c406823862@nixpkgs.nixlore.dev>
In-Reply-To: <43439@nixpkgs.nixlore.dev>
References: <43439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43439#issuecomment-406823862
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a good example 2badf9a, libffi is part of the stdenv so this pulls in a bunch of new dependencies.

Ok good catch. Can we just disable libffi tests in pkgs/stdenv/darwin overrides? We could even break all of these into an ```isBootstrap``` overlay.

My thinking on this is basically that we don't want packages to know anything about the bootstrapping process. They can have flags that are only turned on in bootstrapping but they should only be about things the package would already know about (doCheck, disable ncurses, use this package version, etc.)
