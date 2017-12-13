From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Wed, 13 Dec 2017 20:28:20 +0000
Message-ID: <11698.c351512365@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-351512365
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`raco exe --gui` may add RUNPATH with the paths to the directories with GUI libraries.

> paths would go stale unless executable is inside Nix store

It is the same for all executables. (There is a third party utility to prevent garbage collection of dependencies of an arbitrary path by registering an appropriate GC root; it was announced this autumn but I forgot its name.)
