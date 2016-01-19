From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 12:49:54 +0000
Message-ID: <12474.c172843705@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172843705
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly do we gain by using this variant of `/usr/bin/env` instead of the one from `coreutils` or `busybox`?
- `stdenv.mkDerivation` depends on `coreutils` anyway, so using this variant  during builds would actually _add_ code to the environment rather than save some.
- Build products _might_ contain scripts that refer to `/usr/bin/env`, but in practice they don't because the `patchShebangs` hook removes them.

I'm not sure whether I see the benefits.
