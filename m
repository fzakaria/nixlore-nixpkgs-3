From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update cups to 2.0.2
Date: Sun, 03 May 2015 09:38:38 +0000
Message-ID: <7654.c98460660@nixpkgs.nixlore.dev>
In-Reply-To: <7654@nixpkgs.nixlore.dev>
References: <7654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7654#issuecomment-98460660
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also solves my issue in detecting remote printers via DNSSD. It doesn't suffice to build `cups-filters` (`cups-browsed`) with DNSSD support. We need to build cups with DNSSD support as well. Otherwise the detected printers won't show up in the web interface.

I’m not really sure about this, but this sounds suspicious. All `cups-browsed` does is add a remote IPP printer. Why would CUPS need avahi to use it, when it’s just IPP?
