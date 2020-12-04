From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave packages documentation missing
Date: Fri, 04 Dec 2020 20:00:05 +0000
Message-ID: <65398.c738988746@nixpkgs.nixlore.dev>
In-Reply-To: <65398@nixpkgs.nixlore.dev>
References: <65398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65398#issuecomment-738988746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had hopes that the Octave 6 release will come before my semester will start, but it didn't, and now I'm more then busy. I'll note here though that there are a few related PRs I'd like to get in, for the sake of improving the derivation in general:

- https://github.com/NixOS/nixpkgs/pull/98500
- https://github.com/NixOS/nixpkgs/pull/98485

Other then that, I experimented a bit with the idea of fetching all octave packages from octave forge and even fetching the dependencies of each, by scraping the website. The idea is documented here:

https://github.com/NixOS/nixpkgs/compare/master...doronbehar:pkg/octave/pkgs

It's a rough sketch, and the idea is to write a script that will create a list of sources and their deps to generate (perhaps only initially) a list of Nix expressions - sources and their deps & descriptions, a bit like how the lua modules list is generated. If anyone here has more motivation * time you are welcome to work on this.
