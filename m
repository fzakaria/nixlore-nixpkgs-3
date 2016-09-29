From: "jxy" <jxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Thu, 29 Sep 2016 16:23:47 +0000
Message-ID: <18995.c250517470@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-250517470
X-GitHub-Login: jxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is why recently gdb suddenly tells me different things in my code and gcc no longer does a good job optimizing my code.  I almost thought gcc 5.4 had optimization regressions.

How do I get back a reasonable working gcc?  Which nixpkgs version should I revert to?

Does this mean I should put `hardeningDisable = [ "all" ];` in all of my custom nix files for my HPC production code, eg, mpich3?

I'm using nixpkgs on a ubuntu without root privilege.

It is NOT okay to leave `-O`anything in `extraAfter`!
