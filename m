From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.10 isn't built with a GHC bindist
Date: Sun, 22 Nov 2015 19:50:53 +0000
Message-ID: <11179.c158793359@nixpkgs.nixlore.dev>
In-Reply-To: <11179@nixpkgs.nixlore.dev>
References: <11179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11179#issuecomment-158793359
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary distribution was built with shared library support enabled, so there were over a dozen `.so` files littered all over the source hierarchy that needed non-trivial `patchelf` logic to find each other. I tried to make the compiler work on NixOS for a while and eventually just gave up. It's not a hard problem to solve, it's just tedious.
