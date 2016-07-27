From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble updating iproute2 to 4.6.0
Date: Wed, 27 Jul 2016 09:41:57 +0000
Message-ID: <17259.c235537840@nixpkgs.nixlore.dev>
In-Reply-To: <17259@nixpkgs.nixlore.dev>
References: <17259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17259#issuecomment-235537840
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts: I believe this is caused by additions to the Makefile in Version 4.6.0:

```
PREFIX?=/usr
DATADIR?=$(PREFIX)/share
BASH_COMPDIR?=$(DATADIR)/bash-completion/completions
```
