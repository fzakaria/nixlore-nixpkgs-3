From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit not able to build on recent versions of release-19.03 and master
Date: Wed, 20 Mar 2019 03:37:56 +0000
Message-ID: <57939.c474672150@nixpkgs.nixlore.dev>
In-Reply-To: <57939@nixpkgs.nixlore.dev>
References: <57939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57939#issuecomment-474672150
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into this a little more, it appears that building cudatoolkit was broken by commit f4839744897 from #56018.

Adding an exception to not try running `cuda-gdb` within the postinstallcheck section appears to fix this and allows `cudatoolkit` to successfully build:

https://github.com/NixOS/nixpkgs/blob/419fbda8d9c4b0b591e7edf8c32dd4736f12ddee/pkgs/development/compilers/cudatoolkit/default.nix#L155-L164
