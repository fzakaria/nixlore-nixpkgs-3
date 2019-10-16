From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg-pkcs11-scd: init at 0.9.2
Date: Wed, 16 Oct 2019 21:41:17 +0000
Message-ID: <71266.c542903473@nixpkgs.nixlore.dev>
In-Reply-To: <71266@nixpkgs.nixlore.dev>
References: <71266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71266#issuecomment-542903473
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc good question.

Although any given user can only use one of pcscd or gnupg-pkcs11-scd, it doesn't hurt to have both running - ie they don't conflict.  This is because access is controlled via the `scdaemon-program` option of `gpg-agent.conf` - they're not fighting to listen on the same socket or anything.

So it's possible (and indeed I have verified) to use gnupg-pkcs11-scd even if `services.pcscd.enable` is `true`.  But if you're using this, you probably want it to be `false` because you probably won't be using pcscd.
