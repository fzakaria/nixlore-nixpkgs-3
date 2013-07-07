From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk doesn't compile on stdenv-updates
Date: Sun, 07 Jul 2013 18:32:16 +0000
Message-ID: <707.c20575029@nixpkgs.nixlore.dev>
In-Reply-To: <707@nixpkgs.nixlore.dev>
References: <707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/707#issuecomment-20575029
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing with git-bisect.

From what I can tell, merging stdenv-updates-gcc47 into stdenv-updates at 637e799e introduced the error.  (It is possible I have the two branches confused.)

Confusing the matter a bit: if I look at the commit from stdenv-updates-gcc47 that was merged in (755dac3c), I get a build error earlier in the build process about '"__LEAF" redefined' (https://gist.github.com/falsifian/551fe2570a3fbaa77655).  Merging it into stdenv-updates seemes to have gotten rid of that error; I suppose this allowed the -ljvm error to appear later in the build.

On the stdenv-updates-gcc47 branch, commit 601b69a2 changed gcc to gcc47, so maybe that introduced the problem.  I'm going to try building its parent commit.
