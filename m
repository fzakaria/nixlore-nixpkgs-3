From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: init at 7.200.1b
Date: Wed, 06 Jul 2016 20:01:24 +0000
Message-ID: <16158.c230889141@nixpkgs.nixlore.dev>
In-Reply-To: <16158@nixpkgs.nixlore.dev>
References: <16158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16158#issuecomment-230889141
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both seemed to work for me. (Which I find rather confusing actually.)

Use `long`, it should be 64-bit. Probably both work because it's a little-endian platform, so the first 64 bits of a 64-bit `long` and the equivalent 128-bit `long long` are the same.

> The superlu dependency seems to choke on openblas, so openblasCompat might be the better choice actually...

You probably do need to use the same BLAS everywhere, but I can't be sure.
