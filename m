From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump: init at 0.4b46
Date: Fri, 28 Aug 2020 15:31:50 +0000
Message-ID: <85934.c682717735@nixpkgs.nixlore.dev>
In-Reply-To: <85934@nixpkgs.nixlore.dev>
References: <85934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85934#issuecomment-682717735
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked into `sbin`. It looks like `pkgs/build-support/setup-hooks/move-sbin.sh` automatically moves the contents of `sbin` to `bin` and creates the symlink from `sbin` to `bin`, probably during the fixup phase.

Whoever wrote `move-sbin.sh` decided it should create the `sbin` symlink; not sure it makes sense to add complexity by overriding that behaviour on a case-by-case basis.
