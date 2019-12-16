From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg package has build timestamps in manpages
Date: Mon, 16 Dec 2019 17:15:48 +0000
Message-ID: <75687.c566155439@nixpkgs.nixlore.dev>
In-Reply-To: <75687@nixpkgs.nixlore.dev>
References: <75687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75687#issuecomment-566155439
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does `make all` in `docs`, and `all` includes `defsincdate`.

For some reason `make` decides the `defsincdate` on disk needs to be rebuilt (causing it to get emptied), even though all the `gnupg_TEXINFOS` inputs are older.
