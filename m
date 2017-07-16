From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sun, 16 Jul 2017 16:33:16 +0000
Message-ID: <27319.c315620566@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315620566
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco 

I like the fact that we have both the set of arguments (`args`) and the value (`val`) which overridable in one function, as this follow the idea that @peti and I discussed at the FOSDEM for pushing the mutation of these under the same operator ( https://github.com/NixOS/rfcs/pull/3 )

Still, I fail to understand the need for `output`, and why it would be different than `self`, can you clarify a bit more?  `self` is supposed to be the latest state, so `output` sounds redundant, or this is a bug in the implementation of `self`.

One of the comment describes `self` being the state of one package before any override.  Than is not supposed to be its meaning.  Is this a desired feature, to have access to the package before any of its override?  Why should we privileged the first implementation over the overridden implementation of a package?
