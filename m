From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default integer size in Fortran
Date: Mon, 08 Jun 2020 22:04:25 +0000
Message-ID: <35208.c640911806@nixpkgs.nixlore.dev>
In-Reply-To: <35208@nixpkgs.nixlore.dev>
References: <35208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35208#issuecomment-640911806
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just run into this problem with `opencv`. `opencv`'s python bindings depend on numpy... which is 4-byte only. But we're feeding 8-byte `openblas` to `opencv`. This leads to segfaults when you need to use `opencv` and `numpy.linalg` in the same program.
