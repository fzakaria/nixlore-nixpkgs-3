From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Tue, 25 Feb 2020 10:32:05 +0000
Message-ID: <80953.c590798370@nixpkgs.nixlore.dev>
In-Reply-To: <80953@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#issuecomment-590798370
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This turned out to be a longer response then initially anticipated.
Just thought giving more context ot my thoughts is probably not a bad
idea.)


On 16:09 24.02.20, Uri Baghin wrote:
> Isn't this an issue with fixed output derivations in general? Since
> they check the output hash before checking whether the inputs are the
> same you can change the inputs and still get the old cached value.

Yes that is true. Do you have an alternative approach to implementing
this? Keep in mind that all the usual fetchers used within Nixpkgs are
also just fixed output derivations. There we do not care what version of
curl was used. We only care about the resulting hash being the same.

Fixed output derivations being abused like they are in
`buildBazelPackage` and `buildRustPackage` is the issue here. They
shouldn't be used to generate code. They should just fetch something and
be done.

> This affects more than just bazel version changes, for example other
> `buildInputs` changes would also be potentially ignored like that. I
> think this issue should be addressed in fixed output derivations in
> general, not worked around with a specific hack like this.

Yes that is an issue. IMO the entire "fixed output" fetching using bazel
(or cargo or whatever) is a hack. They do not operate on a single URL
that they fetch but they fetch a complex tree of directories (with
generated files?).

As I tried to explain in the PR description tracking all the inputs can
go both ways. It can either mean that whenever someone changes stdenv
you'll have to update all the fixed output hashes. This yields a great
amount of useless work nobody wants to do. The other extreme is the
current situation (before this PR) where nothing actually invalidates
the fixed outputs and thus we continue using stuff that isn't
reproducible anymore.

In the past we took a similar route (to this PR) within the
`buildRustPackage` expression. There `cargo vendor` is used to download
all the dependencies before the build is executed. In contrast to what
bazel seems to be doing `cargo vendor` is just a fancy way to iterate
through URLs and writing those files to a folder.

In the rust world we are comparing the lockfile that is part of the
fixed output to the lockfile that the sources ship:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default.nix#L118

While in the rust ecosystem the way to fetch things is trivial (just
invoke `cargo vendor`) and gives you the same outputs every time the
same doesn't seem to be true for Bazel. As you at least pass a few
arguments to the specific bazel version.

I am not trying to solve the entire problem space here. I am trying to
make our lifes better by not having silently rotting expressions in
nixpkgs. I lost many days of my life by debugging why tensorflow
wouldn't build anymore. It doesn't help if the fixed outputs aren't
reproducible and you only notice that a year later.

The build system should at least yell at you if you generate them from
another bazel version. Arguable they should probably also bark at you if
the `src` attribute of the package changes.

This PR is about finding an intermediate solution. If you have a great
idea to fix all of the fixed output pains I am all ears and I am very
happy to look into it. For the time being something like this is IMHO
eagerly needed.
