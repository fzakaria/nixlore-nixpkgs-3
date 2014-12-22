From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Mon, 22 Dec 2014 09:20:43 +0000
Message-ID: <5409.c67816663@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-67816663
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to find a fix for this, but it seems my experience has not been enough.

Maybe the following hint found in `cups-1.7.5-r2.ebuild` from gentoo may help:

> CUPS-1.6 no longer supports automatic remote printers or implicit classes
> via the CUPS, LDAP, or SLP protocols, i.e. "network browsing".
> You will have to find printers using zeroconf/avahi instead, enter
> the location manually, or run cups-browsed from net-print/cups-filters
> which re-adds that functionality as a separate daemon.

In gentoo there is a systemd unit called `cups-browsed.service` which runs `cups-browsed`.
