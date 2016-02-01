From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Mon, 01 Feb 2016 00:46:06 +0000
Message-ID: <7701.c177677177@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-177677177
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe @vcunat It's failing on Darwin because we don't build a shared library for bzip2 there, so bzip2 doesn't get an `out` output. A few questions:
- Why isn't `static` in `dev`?
- Why not replace `bin` with `out` and simply distribute the binaries and the library together?

Whatever we do, we must make sure that
- No derivation is without an `out`; it seems like this should not be the case ever, and
- This restriction is documented.
