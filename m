From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glibc compilation more pure.
Date: Tue, 08 Apr 2014 08:00:44 +0000
Message-ID: <2131.c39821256@nixpkgs.nixlore.dev>
In-Reply-To: <2131@nixpkgs.nixlore.dev>
References: <2131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39821256
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the bootstrap process needs to change, except that it must be
binary deterministic.  Checking this can be done as a test.

An expression that recreates another set of bootstrap binaries based on,
say using tcc to bootstrap an old gcc and then a newer gcc and a set of
bootstrap binaries can be created completely outside of the current system.

That is a bootstrap tarball created from a different trust base.

Then a test case can be created where the two bootstrap tarbals are used to
create gcc/binutils and their checksums can be compared.

I think all of this can be done without changing the current bootstrap,
except maybe by making the actual bootstrap tarball a parameter.

Since such a test can be executed in parallel with the rest of the build,
it shouldn't affect the critical path for the nixos build, and it shouldn't
make the bootstrap process more complex.  In theory.

On Tue, Apr 8, 2014 at 8:53 AM, Vladimír Čunát notifications@github.comwrote:

> You are probably aware of this lecture.
> 
> Yes :-) that's exactly what I recalled when you mentioned security.
> 
> It makes sense, but bringing it to practice seems much harder. Recent
> versions of some packages (like gcc, etc.) apparently only compile when you
> have certain versions/features. And we still want the bootstrap process to
> be relatively fast, so it doesn't take half a day to get a new stdenv after
> we update something. I already thought about having a bootstrapping
> framework that would iterate the build process automatically, and would
> check for fix-pointedness afterwards...
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39816960
> .
