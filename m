From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: xindy is not available
Date: Wed, 15 Jun 2016 14:42:01 +0000
Message-ID: <16207.c226208658@nixpkgs.nixlore.dev>
In-Reply-To: <16207@nixpkgs.nixlore.dev>
References: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207#issuecomment-226208658
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that a shebang needs to be patched for clisp.

Could you help me getting to the build phase? I've tried with
```
nix-shell -E 'with import <nixpkgs> {}; texlive-xindy.bin-2015'
```
and
```
nix-shell -E 'with import <nixpkgs> {}; texlive.combine { inherit(texlive) scheme-basic xindy; }'
```
but no luck :(
