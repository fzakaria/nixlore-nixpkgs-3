From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package postfix contains broken symlinks
Date: Sun, 28 Feb 2016 07:11:01 +0000
Message-ID: <12017.c189806118@nixpkgs.nixlore.dev>
In-Reply-To: <12017@nixpkgs.nixlore.dev>
References: <12017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12017#issuecomment-189806118
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating postfix to 3.0, I just copied this part from the 2.11 derivation.  I think @rickynils originally put this in.  I guess it has something to do with the `/etc/postfix` path being handled correctly--postfix should install to `$out/etc/postfix` and `$out/bin/sendmail`, but use `/etc/postfix` and `$out/bin/sendmail` at runtime--so we prefix everything with `installdir` just during installation and move it to the correct place afterwards.
