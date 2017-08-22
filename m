From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Tue, 22 Aug 2017 16:56:41 +0000
Message-ID: <28464.c324087985@nixpkgs.nixlore.dev>
In-Reply-To: <28464@nixpkgs.nixlore.dev>
References: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324087985
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you want to consider [using PRoot](https://web.archive.org/web/20160829175309/https://nixos.org/wiki/How_to_install_nix_in_home_(on_another_distribution)#PRoot_Installation).  One advantage is you could use our binaries, so as a side-effect you wouldn't have to build libsigsegv at all (unless you have some specific needs).

Another thing is that I suspect the disabled sandboxing might be triggering the problem, but I don't know if it's possible to enable it when using PRoot.
