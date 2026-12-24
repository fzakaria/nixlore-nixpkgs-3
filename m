From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Thu, 24 Dec 2026 14:44:03 +0000
Message-ID: <598096.c8036659450@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-8036659450
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Similarly, i bet we have some vendored but modern crypto libraries (e.g. i know Tor vendors an openssl but keeps it updated) that are fine. And as much as i wish, we won't get rid of the gnu stuff (especially not gpg) any time soon. Differentiating that in a way i feel comfortable to be quoted on is quite hard. This is also what i understand @cpu's valid criticism boils down to, after chatting more on matrix.

What I've been seeing in the thread on GitHub at least - perhaps there's more details in Matrix that I haven't read - is about prioritization between the "top-tier" options, i.e. aws-lc & openssl for the rustls case.

To me, the much more important part is:
* packages that are ranked tier for or worse (not only talking about crypto libs, but especially about dependents) should not be added anymore.
* packages must use distro-level crypto libraries, we don't want to hope that someone updates their Rust pkgs on time, but be certain that we're good once aws-lc is bumped and shipped in a channel. This comes with a bit of nuance:
    * I understand there's exceptions like browsers. I think these can be exempt from that given the high expectations we hold towards people maintaining a browser. Ultimately, __documented__ exceptions sound OK to me, however I'd very much propose to allow @NixOS/security to veto such decisions (veto would of course be binding then).
    * While ring itself isn't a good example for its maintainer status, I think that packages having a vendored codebase, but are effectively a fork of a crypto-library also don't need to link against our distro packaged crypto lib. They're a crypto library on their on that people need to link against after all.

1-3 can be a guideline that's explicitly marked as subject to change. I don't think that should prevent us from making hard rules about problematic packages.

> Realistically i'll run my own infra against https://github.com/torqvana/zeek-pqc for a bit and manually investigate TLS connections that aren't PQC, but that will not be a full scan of nixpkgs. The easy ones are the binary decision "PQ yes/no", after which we'll have a lot that are compatible-by-default (e.g. just "give me tls 1.3" and whatever tls library we use does the decision and defaults to PQC). 

I'd be very curious to learn how this is going to play out and how useful the resutls are compared to the efforts of this.

> Everything else will likely be the responsibility of module maintainers.

In principle I agree, yet I feel a bit uneasy about this given the sheer size of nixpkgs.
So I guess we might want to make some form of "call to action" where we remind all nixpkgs maintainers of exactly that. I don't have a good idea yet on how we could gather a list of modules to look into here.
