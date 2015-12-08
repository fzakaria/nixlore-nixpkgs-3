From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 08 Dec 2015 10:08:38 +0000
Message-ID: <1248.c162838553@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162838553
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you do those commands under `strace`, e.g.: `strace hostname` and
paste it here? Normally (without `-a`) `hostname` should just call
`uname(2)` and do no DNS lookups.

Also show your `/etc/resolv.conf` and `/etc/nsswitch.conf`.
