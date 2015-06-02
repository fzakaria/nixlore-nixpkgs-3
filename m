From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: set certificate location
Date: Tue, 02 Jun 2015 20:14:14 +0000
Message-ID: <8121.c108083489@nixpkgs.nixlore.dev>
In-Reply-To: <8121@nixpkgs.nixlore.dev>
References: <8121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8121#issuecomment-108083489
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do this, we should probably do it for OpenSSL as well, for consistency.

The main argument against it is impurity - a non-chroot build could end up using certificates in `/etc`. But that's probably not very likely.

@wkennington Depending on the certificate bundle directly is tempting but not a good idea from a security perspective, because it makes it hard to revoke a certificate system-wide (you'd have to make sure that you have no package with an obsolete certificate bundle in its closure).
