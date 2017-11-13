From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neomutt: auxillary programs not found
Date: Mon, 13 Nov 2017 17:07:07 +0000
Message-ID: <31609.c343987324@nixpkgs.nixlore.dev>
In-Reply-To: <31609@nixpkgs.nixlore.dev>
References: <31609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31609#issuecomment-343987324
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read a bit, it looks like all `pgp_*_commands` can be skipped with a  `set crypt_use_gpgme = yes`.

As there might still be configurations out there without `crypt_use_gpgme`, I prepared a PR at #31613 wrapping the `neomutt` binary to add the auxillary tools' path. No need for them to be in global `$PATH`, as they are not really used by something other than neomutt ;-)
