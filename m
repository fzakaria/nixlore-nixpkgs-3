From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispell: 3.3.02 -> 3.4.00
Date: Sat, 01 Feb 2020 03:43:59 +0000
Message-ID: <64285.c580987532@nixpkgs.nixlore.dev>
In-Reply-To: <64285@nixpkgs.nixlore.dev>
References: <64285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64285#issuecomment-580987532
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change did not update the source hash, which causes most use cases to continue using the previous source fetched by hash from the hashed-mirror cache:

    $ nix-shell -p ispell
    $ which ispell
    /nix/store/...-ispell-3.4.00/bin/ispell
                          ^^^^^^
    $ ispell -v
    @(#) International Ispell Version 3.3.02 12 Jun 2005
                                      ^^^^^^
