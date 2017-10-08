From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 14:10:42 +0000
Message-ID: <30219.c335009216@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335009216
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. After reading the link you provided I get that the crypto backends should be disabled to decrease the attack surface.
However I am surprised that `gnurl` even made it into nixpkgs, considering that the technical issues for this fork of curl to exist are basically nonexistant on NixOS.
As far as I understand every person worrying about system security could just override the `curl` expression and disable those services.
Additionally it seems a little odd that a library meant to only support http/https and gnutls must explicitly be told during configuration that it shouldn't enable other backends. Maybe we should submit a bug report upstream?
