From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Mon, 28 Sep 2015 05:48:06 +0000
Message-ID: <10091.c143645621@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-143645621
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, try adding `--option allowed-impure-host-deps ‘/System/Library /usr/lib /dev /bin/sh /usr/sbin/sysctl'` to your `nix-env` command. (we should really have an `extra-allowed-impure-host-deps` option..)
