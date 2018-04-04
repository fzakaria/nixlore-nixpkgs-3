From: "jpaulin" <jpaulin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttyrec fails to start: Out of pty's
Date: Wed, 04 Apr 2018 05:44:03 +0000
Message-ID: <18460.c378487030@nixpkgs.nixlore.dev>
In-Reply-To: <18460@nixpkgs.nixlore.dev>
References: <18460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18460#issuecomment-378487030
X-GitHub-Login: jpaulin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ttyrec uses a bunch of pragmas, the C preprocessor's #ifdef and #if defined()
They check for simple things like a symbol having been supplied to the compiler either manually,
or via the environment.
 
These pragmas try to apparently sniff the environment and set "#includes" and other things right accordingly for compilation. I think the problem might be originating from those.

In the root of source folder, this grep will get most of the occurrences:
`
grep -i 'if.*de' *.c
`
