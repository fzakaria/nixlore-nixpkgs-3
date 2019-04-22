From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Mon, 22 Apr 2019 09:25:44 +0000
Message-ID: <8247.c485374635@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-485374635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an action happening right now: https://github.com/NixOS/nixpkgs/pull/58611 (gnutls support).

- - -

Now, the general issue.  Current state (mainly from openssl, now to happen for gnutls):
 - if `$NIX_SSL_CERT_FILE` is set, we use only that file for the default "trust store" (utilizing `secure_getenv()` equivalent, i.e. careful around setuid stuff)
 - otherwise there's some default that includes at least one of the `/etc/ssl/certs/` we have on NixOS (we might hard-code that via a configure-time option, for example).

I see a patch for the first point for `go` as well; other implementations probably don't respect (some of) this ATM.

I can't remember any (other) discussion around this during the past year (or so), but I haven't been watching too much.  So, if this behavior is what we want (rough consensus), I expect it will be best to document somewhere with a link to the most relevant discussion threads &ndash; perhaps in the NixPkgs manual as you suggest.  Any more comments?  (I'd wait with documentation until the gnutls issue gets merged/resolved.)
