From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Tue, 27 Mar 2018 20:16:11 +0000
Message-ID: <37369.c376660226@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-376660226
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Testing and review much appreciated! I've rebased pushed our combined PRs to staging.
> I've also moved `libva-full` to `aliases.nix` and updated `libva1` to use the same `{,-minimal}` convention.

Awesome! Many thanks.

> @oxij To answer an old comment which I forgot to address earlier -- I didn't document `mesa_noglu` vs `libGL` because there's not much change in usage actually -- `mesa_noglu` is only needed when there're specific Mesa libraries you want to use (`libwayland-egl` etc.).

I'm not sure that's entirely correct, because you can, in principle, try to `-lGL` with `libGL` stubs and fail while not requiring any particular `libGL`.
