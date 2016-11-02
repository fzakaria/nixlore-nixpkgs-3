From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Wed, 02 Nov 2016 19:21:35 +0000
Message-ID: <20090.c257971511@nixpkgs.nixlore.dev>
In-Reply-To: <20090@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#issuecomment-257971511
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to look at the derivation for `topkg`, and make your `buildPhase` and `installPhase` similar to its: use `-I …` instead of a symlink; move (or link) the result directory to where it is expected by the nixpkgs version of `findlib`.
