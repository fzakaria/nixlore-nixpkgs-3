From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Thu, 16 May 2019 05:55:17 +0000
Message-ID: <61430.c492927670@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#issuecomment-492927670
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I thought I had built it in a sandbox, but apparently I got fooled by running `nix-build` with `--sandbox`, which does not trigger a rebuild if the package was previously built without `--sandbox`.

Anyway, this package aggressively wants to build using utilities in `/bin` so I had to patch around it.
