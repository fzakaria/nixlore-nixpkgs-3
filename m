From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Fri, 14 Oct 2016 13:54:16 +0000
Message-ID: <8247.c253805355@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-253805355
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have missed something here, but I am pretty sure I got it right.
1. Every package should default to `/etc/ssl/certs/ca-certificates.crt`. This ensures correct behavior on NixOS.
2. Packages should look at NIX_SSL_CERT_FILE, because it is the only way to tell them where to find certificates on hosts where nix is installed as a user. We used to set SSL_CERT_FILE, but it confuses MacOS.

This is the reason why we will set NIX_SSL_CERT_FILE for every user-install of nix.

Now, if for some reason a user of nix on MacOS sets SSL_CERT_FILE to a location with custom certificates, encoded in the old way such that it does not confuse MacOS, then that user has a perfectly valid installation. By setting NIX_SSL_CERT_FILE and making packages use that instead of SSL_CERT_FILE when defined, then the above user will see nix-provided openssl look in the wrong location, because we have just overwritten his cache location[1].

My point is that certificate and trust management are **crittical**. _Users should be warned and our decisions should be motivated and expained._

I will write such an email, and ensure it is reviewed before sending it on the mailing list.

---

[1] One solution might be to use `${SSL_CERT_FILE:-${NIX_SSL_CERT_FILE:-/etc/ssl/certs/ca-certificates.crt}` instead of `${NIX_SSL_CERT_FILE:-${SSL_CERT_FILE:-/etc/ssl/certs/ca-certificates.crt}` but this is not my point.
