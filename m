From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing hledger and hledger-ui to the same env
Date: Wed, 16 Jan 2019 14:51:13 +0000
Message-ID: <53936.c454806435@nixpkgs.nixlore.dev>
In-Reply-To: <53936@nixpkgs.nixlore.dev>
References: <53936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53936#issuecomment-454806435
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a packaging problem - the hledger package doesn't ship with the hledger-ui command and so it shouldn't have the hledger-ui manual.

The relevant code has been introduced in #34301:

https://github.com/NixOS/nixpkgs/blob/d637039acfae15295e288a55a73741b4561ef300/pkgs/development/haskell-modules/configuration-common.nix#L961-L1003
