From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnujump: crashes with segmentation fault
Date: Mon, 18 May 2020 13:41:01 +0000
Message-ID: <86906.c630190648@nixpkgs.nixlore.dev>
In-Reply-To: <86906@nixpkgs.nixlore.dev>
References: <86906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86906#issuecomment-630190648
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a SDL_image issue, since other packages that depend on it started failing, for example `zaz` and `kobodeluxe`. Gdb says the segfault happens on SDL_SetAlpha, line 589 of surface.c.
