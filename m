From: "akc" <akc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex doesn't find gpg
Date: Mon, 07 Jul 2014 16:14:20 +0000
Message-ID: <3103.c48200351@nixpkgs.nixlore.dev>
In-Reply-To: <3103@nixpkgs.nixlore.dev>
References: <3103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3103#issuecomment-48200351
X-GitHub-Login: akc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess so ...

git-annex has four ways of doing encryption of so called special remotes: none, shared, hybrid, and pubkey. The latter two require gnupg1.

I noted that gnupg1 is declared as input in the nix-expression for git-annex. That lead me to think that the intention was that the hybrid and pubkey modes would work "out of the box", but I see now that I was probably jumping to conclusions.

That is, one should not consider gnupg1 a runtime dependency for git-annex as it is possible to use git-annex without gnupg1 if one refrains from using encryption, or use shared keys (or don't use any special remotes at all). And thus what I reported was not a bug, but expected behavior. Is this the reasoning? (which is fine with me)
