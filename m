From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 15:42:17 +0000
Message-ID: <32954.c353622052@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353622052
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, glibc derivation can only fetch using built-in Nix `fetchurl` that doesn't handle `postFetch`, and I don't think `fetchzip` is available during bootstrap, so it should probably just fetch tarball from https://gitlab.com/vcunat/glibc/repository/5da0de4de5e8b9576475432b94fa0a486fd9389f/archive.tar.gz via `fetchurl`. It's not really deterministic, though, I'm not sure how to fix that.

Great that GitLab supports auto-updating mirrors!

(`fetchpatch` scripts, for reference: [patch-glibc.tar.gz](https://github.com/NixOS/nixpkgs/files/1583836/patch-glibc.tar.gz))
