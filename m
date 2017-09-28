From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reconsider exporting LD, AS, STRIP etc. in non-cross builds
Date: Thu, 28 Sep 2017 18:44:16 +0000
Message-ID: <29846.c332928023@nixpkgs.nixlore.dev>
In-Reply-To: <29846@nixpkgs.nixlore.dev>
References: <29846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29846#issuecomment-332928023
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to take a while to respond to this; was busy preparing a talk (on my cross compilation work).

@globin basically said everything I wanted to say. Sure, this has been a slight nuisance for native builds, but temporarily while it still new. Going forward, it simplifies things by unifying with the cross case, which is essential if we wish for that to not bit-rot. FWIW, Exherbo, the distribution which pioneered the method of unifying cross and native I've taken, does this and needs the same overrides too: https://git.exherbo.org/arbor.git/tree/packages/dev-lang/perl/perl-5.exlib#n115 --- I only found the overrides after we started adding them too!

On the documentation side, I think I've covered this fairly well already. See: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-1709.xml#L283 and https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv.xml#L1371. Happy to add anything more though.

And yes, `CMD` should definitely be unset, like `role` (and renamed to `cmd` too).
