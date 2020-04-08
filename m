From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: init at 4.5.0
Date: Wed, 08 Apr 2020 17:38:05 +0000
Message-ID: <84730.c611093818@nixpkgs.nixlore.dev>
In-Reply-To: <84730@nixpkgs.nixlore.dev>
References: <84730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84730#issuecomment-611093818
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the prompt review!  Replacing the `buildPhase` with `makeFlags` unfortunately doesn't work, likely because the Makefile has imperfect dependencies.  `make mlkit` must finish completely before running `make mlkib_libs`.
