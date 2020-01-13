From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: password-store-1.7.3 fails to build on darwin
Date: Mon, 13 Jan 2020 17:51:28 +0000
Message-ID: <58975.c573787245@nixpkgs.nixlore.dev>
In-Reply-To: <58975@nixpkgs.nixlore.dev>
References: <58975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58975#issuecomment-573787245
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing that gives me an idea. I think `TMPDIR` is probably not set vs /var/folders/..., where the latter case results in tests trying to create unix sockets with a path that's longer than allowed.

Using the following will probably resolve this issue for both cases without having to disable the tests https://github.com/NixOS/nixpkgs/commit/77a9745d7ac675883fdbe8c448b5b94904cd2d2a
