From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4 package overrides
Date: Tue, 30 Jan 2018 03:07:08 +0000
Message-ID: <34404.c361462610@nixpkgs.nixlore.dev>
In-Reply-To: <34404@nixpkgs.nixlore.dev>
References: <34404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34404#issuecomment-361462610
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, this PR is not _yet_ intended for merging -- rather to gather your feedback.

Compared to the previous situation this set of overrides has:

1. Trim of every non-essential override.
2. Proof that every remaining property override is necessary -- citing the error messages during build, if the said property override is not provided.

This has been derived 95% automatically -- the remainder (just two overrides) was explained manually.

As I remember the previous conversation (in https://github.com/NixOS/nixpkgs/pull/34023), what remains to be done is:
> (b) known to upstream,

This part only makes sense to satisfy if the fix hasn't been mainlined yet.

Thankfully, the automation I have right now is helpful enough to ease that filtering -- and supply classification otherwise -- if you look at the overrides, they are grouped in ~~three~~ four categories: 
1. on Hackage, waiting for import
2. upstreamed, no Hackage release yet
3. not upstreamed, with PR numbers
4. non-code, configuration-only changes (jailbreaking, test disables etc.)

So.. I guess I'd appreciate any feedback you might have : -)
