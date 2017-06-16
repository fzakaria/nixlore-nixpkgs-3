From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: allow use of ports < 1024
Date: Fri, 16 Jun 2017 21:34:54 +0000
Message-ID: <26632.c309139503@nixpkgs.nixlore.dev>
In-Reply-To: <26632@nixpkgs.nixlore.dev>
References: <26632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26632#issuecomment-309139503
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder about the ownership of `RuntimeDirectory` though. Does the privsep fixup the ownership of that directory (to the extent that it is used at all, I've not looked very closely)? Otherwise, this change could introduce a regression wrt. to `RuntimeDirectory` ownership.
