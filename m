From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Racket_doesn=E2=80=99t_install_on_darwin?=
Date: Tue, 08 Jan 2019 07:00:32 +0000
Message-ID: <53389.c452195511@nixpkgs.nixlore.dev>
In-Reply-To: <53389@nixpkgs.nixlore.dev>
References: <53389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53389#issuecomment-452195511
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `racketWithPackages` and making `racket` unnecessary (replaced with racket-minimal) is exactly where I want to take `racket2nix` and `buildRacket`. Still some work to do before that's a reality. Work out the kinks and those caveats.

Currently with racket2nix on Linux you can nix-build a drracket on racket-minimal (the default) and get the IDE up and running, but as soon as you try to do anything, it will try to write something to a path inside the store.
