From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Mon, 05 Oct 2015 12:52:09 +0000
Message-ID: <10215.c145518304@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145518304
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @Ericson2314 to be honest, it might be a bit premature to talk about (Stackage) LTS support yet. Let me clarify.

There are two different issues here:
1. When we speak about “LTS” we mean “Stackage LTS”, that is, a package set that pins each Haskell library to particular version. As of today there isn't a Stackage LTS version intended to work well with GHCJS, mainly because there hasn't been any public release of GHCJS in Hackage. So, for that reason, talking about having a package set for GHCJS based on Stackage LTS is a bit premature. 
2. The other issue is that, when working on a project intended to build both with GHC and GHCJS, it is desirable to pin the Haskell libraries that are used in the package sets for both compilers to the same version. This is desirable because otherwise the behavior of your project may be different depending on which compiler it was used. For example, if our project involves an HTTP server compiled with GHC and an HTTP client compiled with GHCJS, one wants to ensure that the version of `aeson` used in both applications is the same, so as to guarantee that JSON encoding and decoding between the two programs is compatible and predictable.

Personally, I think it is too early to try and solve problem 1, as there hasn't been an official Stackage LTS release designed to work well GHCJS. Nevertheless, there has been some progress on that front upstream anticipating an upcoming release of GHCJS, so it might be worth trying to keep up with those ongoing efforts: https://github.com/commercialhaskell/stack/issues/337

Regarding point 2: That is desirable with our without Stackage LTS, and it can exist today. For example, we can have a package set named `ghc7102_for_ghcjsHEAD` (or similar names) that would be just like `ghc7102` but with the versions of the packages offered matching those in `ghcjsHEAD`. Notice that this is useful even in light of an official Stackage LTS release, as Stackage LTS usually runs a bit behind the latest versions of some packages in Hackage, and more often than not, when one wants to work on a new version of a package, the versions offered in Stackage LTS are not new enough. 

I have been meaning to send a pull request creating the `ghc7102_for_ghcjsHEAD` package suggested above, but I haven't had the time to do so yet. 

/cc @mayhewluke
