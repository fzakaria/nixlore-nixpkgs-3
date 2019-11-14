From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBC drivers for sqlite seem to be broken
Date: Thu, 14 Nov 2019 02:24:40 +0000
Message-ID: <73258.c553694309@nixpkgs.nixlore.dev>
In-Reply-To: <73258@nixpkgs.nixlore.dev>
References: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258#issuecomment-553694309
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the `mariadb` with NixOS `18.09`, `19.09`, and `20.03` and they all failed with the same error: `[01000][unixODBC][Driver Manager]Can't open lib '/nix/store/HASH/lib/libmaodbc.so' : file not found`. Bad news.

Unfortunately I don't have time to dig into this too much, though if I had to take a stab in the dark I would guess `ldd` might shed some light...
