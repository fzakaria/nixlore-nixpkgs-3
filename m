From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Sun, 25 Sep 2016 19:01:34 +0000
Message-ID: <14472.c249439608@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-249439608
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since my mandoc efforts aren't going anywhere, I'll probably be sticking to stable for a while so a few things to note for anyone interested in doing a module:
1. man-db has a setuid option that should be coupled with a man user and service for building the system database.
2. the database is built once for the system (or the man user\group), and once for the user's packages. The building is done differently for each (_mandb_ _mandb -u_) to eliminate duplicating the system entries.

Overall, just avoid running man-db \ groff as root in a module and it should safe enough to build docs. The user data-base is still open to a sneaky `.sy` instructions coupled with a groff deference that would allow triggering the unsafe instructions (it's a big non web facing package so there's a couple of those)... But it can't be helped.

Good luck :)
