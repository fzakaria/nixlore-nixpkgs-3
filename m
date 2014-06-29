From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal.mkDerivation shouldn't copy over dist/
Date: Sun, 29 Jun 2014 14:33:16 +0000
Message-ID: <3112.c47456381@nixpkgs.nixlore.dev>
In-Reply-To: <3112@nixpkgs.nixlore.dev>
References: <3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3112#issuecomment-47456381
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could argue this is up to you - there is `builtins.filterTree` or something which can be used to filter out certain files. If you're doing `src = ./.` then you're saying "this package requires _everything_ in this directory to build", but you really mean "this package requires everything except `dist/`".
