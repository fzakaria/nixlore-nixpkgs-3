From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Fri, 18 Nov 2016 13:54:53 +0000
Message-ID: <20490.c261536781@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261536781
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I've tracked down the issue. It occurs in `scripts/Makefile.modinst` where a list of files is passed via command line, exceeding the arglist limit. The result is that the list of modules to be installed is empty, which explains the problem we're encountering here. Why this would occur for grsecurity and not the other kernels, I've no clue, but I suspect there's a more fundamental issue somewhere.

I "fixed" the problem by patching `Makefile.modinst` to use `find -exec` to process the files. I'll probably push the patch as a temporary fix until the actual cause is identified.
