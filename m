From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Tue, 05 Feb 2019 18:06:26 +0000
Message-ID: <55276.c460741795@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-460741795
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was only thinking about adding a path to additional nss modules (and only those not provided via glibc itself).

About being able to run 32bit binaries, I need to read on on how that works on other distros - they should have a global `/etc/ld.so.conf`.

This is not only to fix mdns resolving, but also about other resources provided via additional nss modules, like ldap user lookup through nss.

I'd be fine with proxying things through nscd, but glibc falling back to local resolving which does things differently is really inconsistent too.

If I find the time, I might dig into glibc and whether there is some keepalive mechanism.
