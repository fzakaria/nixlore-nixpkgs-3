From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Mon, 27 Mar 2017 14:21:11 +0000
Message-ID: <24197.c289468347@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-289468347
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we used to have a dedicated darwin-specific `gfortran` expression but I killed that because the shared one seemed to work fine (it was an older version and required separate maintenance that nobody was providing). All was fine until I realized that the `libgfortran` wasn't showing up so things that depend on `libgfortran` now break...

I haven't seen anything obviously wrong with `gcc`, but since it shares the expression/builder with `gfortran,` this is hurting any Darwin project that uses Fortran.
