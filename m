From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: set certificate location
Date: Tue, 02 Jun 2015 20:37:57 +0000
Message-ID: <8121.c108091242@nixpkgs.nixlore.dev>
In-Reply-To: <8121@nixpkgs.nixlore.dev>
References: <8121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8121#issuecomment-108091242
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have the same problem with a bug in an ssl implementation, you still
have to replace packages which depend on it. This applies to any
application with a security vulnerability. CA certificates hardly seem like
a special case. Users need to patch their software as with any security
update.

If you look at the frequency of updates, openssl alone is on par with the
number of ca updates. Should we provide openssl at the system level too to
ensure it gets updates?

These default certificates should be only used in the fallback case. The
NixOS system or any other system can override this setting with an
environment variable which we already use in nixos. You could even apply it
to every service and make it overridable.

This also doesn't fix the issue of a system rollback rolling back a ca
bundle.

On Tue, Jun 2, 2015, 13:14 Eelco Dolstra notifications@github.com wrote:

> If we do this, we should probably do it for OpenSSL as well, for
> consistency.
> 
> The main argument against it is impurity - a non-chroot build could end up
> using certificates in /etc. But that's probably not very likely.
> 
> @wkennington https://github.com/wkennington Depending on the
> certificate bundle directly is tempting but not a good idea from a security
> perspective, because it makes it hard to revoke a certificate system-wide
> (you'd have to make sure that you have no package with an obsolete
> certificate bundle in its closure).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8121#issuecomment-108083489.
