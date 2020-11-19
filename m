From: "jamesdbrock" <jamesdbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to write a derivation for a stack application
Date: Thu, 19 Nov 2020 07:32:55 +0000
Message-ID: <57942.c730186987@nixpkgs.nixlore.dev>
In-Reply-To: <57942@nixpkgs.nixlore.dev>
References: <57942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57942#issuecomment-730186987
X-GitHub-Login: jamesdbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone reading this: I was having a similar problem, and I found the instructions at the bottom of this page:

https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats

and set these environment variables in my derivation:

```
NIX_REDIRECTS = "/etc/protocols=${self.iana-etc}/etc/protocols";
LD_PRELOAD = "${self.libredirect}/lib/libredirect.so";
```
and that worked for me.
