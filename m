From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: xindy is not available
Date: Wed, 15 Jun 2016 15:36:53 +0000
Message-ID: <16207.c226226526@nixpkgs.nixlore.dev>
In-Reply-To: <16207@nixpkgs.nixlore.dev>
References: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207#issuecomment-226226526
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, my nix-fu is limited, so I had to extract the sources manually and experiment with them. I have found out that xindy (as a Perl script) invokes at some point clisp, so the relevant line in the xindy script needs to be changed.

I made it work in my NixOS installation by adding the following in the postInstall step (thanks to obadz and clever from Freenode #nixos):

```
substituteInPlace "$out"/bin/xindy --replace "'clisp'" "'${clisp}/bin/clisp'"
```

Just be careful to maintain the single quotes ("'clisp'" vs "clisp"), there are multiple clisp in xindy, but only one 'clisp'.
