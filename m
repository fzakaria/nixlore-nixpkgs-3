From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sun, 14 May 2017 13:51:23 +0000
Message-ID: <25763.c301314818@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301314818
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I can imagine we should support this, especially for those working with non-Nix-managed Python packages.

@FRidh I agree, as it can become very difficult and time intensive to keep large/complicated projects (like glusterfs, packaging which I found this issue) patched.

> Adding binutils does add 26 MB to the closure size, and it would require the Python interpreter which I prefer not to. Adding those other programs you mention would make the closure size even larger.
> 
> How about we instead patch the interpreter to error when none of these programs are on PATH?

@FRidh Hmm, this sounds problematic to me. If upstream says "requires one of {ld,objdump,gcc} to run as intended", I don't think we should say "no, it doesn't" in the name of closure sizes. Especially not because it is easy to go unnoticed; Python devs may think "we already have a dependency on ld, so we can use it in this other place for this other feature as well", and then we might have another thing that silently fails at run-time on NixOS.
To me, it seems like an upstream problem that when they want the Python distribution to be lightweight, they should minimise their dependencies.

Another solution might be to make Python 3.6 depend on a slimmed down version of `binutils` that only provies what Python needs (`ld` by itself seems quite a lot smaller than the full 26 MB).

> and it would require the Python interpreter which I prefer not to

@FRidh I don't understand this part, what do you mean here? It (Python 3.6) ... would require a Python interpreter?
