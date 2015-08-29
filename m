From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Sat, 29 Aug 2015 06:27:52 +0000
Message-ID: <9504.c135946803@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-135946803
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it has to do with the case where you pull the binary for one of
the derivations in a multi-derivation output, and then you try and use one
of the other derivations without a binary substitute available. Nix tries
to build the package, and then fails to install to the already existing
derivation causing the whole thing to fail.

On Fri, Aug 28, 2015 at 11:21 PM Vladimír Čunát notifications@github.com
wrote:

> What kind of nix-shell invocation is it? (I wonder if it's nix-shell
> specific.)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-135946294.
