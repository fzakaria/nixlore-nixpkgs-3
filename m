From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Wed, 08 May 2013 14:39:40 +0000
Message-ID: <310.c17610110@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17610110
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its still true: to get a discussion going - the only way is comitting something
to trunk:

How do I understand the base class problem?

If you change the base class, everything derived from it will change. Thus you
have to retest everything derived from it, right?

We have to kinds of packages:
- gcc like well maintained packages
- less maintained packages

If you base your package on gcc, rather than on gcc-4.3, you also have the base
class problem: If you update, packages _will_ break. same applies to glib, gtk.
So the base class problem is everywhere.
If you avoid the base class, you end up having security risks, because some
packages still depend on old broken code (eg PHP 5.2 even does no longer compile,
not because the derivation code was changed, but because openssl had to be
updated for security reasons)

So I think its easy to say "the base class problem" is always there.

Let's get into details. Example:

  test_derivation = stdenv.mkDerivation( stdenv.lib.mergeAttrsByVersion "name" "2.0" {

```
"git" = {
  # git requires something totally different, don't inherit
  mergeAttrBy.buildInputs = (a: b: b); # change b to a, and you'll get the exception
  buildInputs = [ A-new B-new C-new ]
  # X is broken in git version, --enable-X --disable-X will be passed, but the latter should win
  configureFlags = [ "--disable-X" ];
}
"2.0" = {
  buildInputs =  [ "input" "new-X" ];
};
"1.5" = {
  buildInputs =  [ "old-X" ];
}
} {
  name = "x";
  src = "none";
  buildInputs =  [ A B C ];
  configureFlags = [ "--enable-X" ];

  mergeAttrBy.src = "define source merge function"; # does not make sense, but could be done.
});
```

Because mergeAttrsByFuncDefaults(Clean) derives merge behaviour from the
mergeAttrBy name which is passed using the attrs its easy to extend.
Yes - there is another "base class problem", you have to lookup 

```
mergeAttrs = listToAttrs (map (n : nameValuePair n lib.concat)
  [ "nativeBuildInputs" "buildInputs" "propagatedBuildInputs" "configureFlags" "prePhases" "postAll" "patches" ])
// listToAttrs (map (n : nameValuePair n lib.mergeAttrs) [ "passthru" "meta" "cfg" "flags" ])
// listToAttrs (map (n : nameValuePair n (a: b: "${a}\n${b}") ) [ "preConfigure" "postInstall" ])
```

default definition, which is also defined in lib/misc.nix to find out what is actually happening.
But there is a faster way: add (throw "x") to any list, and see whether there
is an evaluation error. If there is - things get merged :)

Having a look at the example above you'll notice that opting-out from merging
is possible - but things get complicated - so in such a case I'd agree to
remove the base class for the buildInputs attr name.
And that exactly is the strength: You can avoid duplication, while adopting a
derivation to new requirements (making a new version compile) - thereby minimizing 
code duplication.

The worst thing which could happen is that you end up in:

  test_derivation = stdenv.mkDerivation( stdenv.lib.mergeAttrsByVersion "name" "2.0" {
    "git" = { all items here };
    "2.0" = { all items here };
    "1.5" = { all items here };
  } {
      meta = {  this is left, still shared };
  });

and you also got rid of the base class transition. However keep in mind that
using it did never - require to introduce new files. However the code was not
written for such extrem cases - it was written for the average case where only
some attrs (src, additional buildInputs) happen.

Another example is: https://github.com/NixOS/nixpkgs/blob/7d9607f1511bfe496fcd77ef735e7fc7f1c6eb9f/pkgs/development/libraries/dbus/default.nix
its only using mergeAttrsByFuncDefaults(Clean), and configureFlags get
naturally shared - which is what you usually want. Its like passing unpack code
to setup.sh _by default_ - it tries to make the case I feel is more common, easy.

Overridding configure flags may just work - because the last flag should be
honored by the configure script.
If configureFlags fails, you can opt-out like show above, better is breaking
the base class problem the way Eelco prefers for at least that one attr name.

Let's summarize:
- If you don't abuse the usage - the main difference is that everything may end
  up in one file, but separate.
- If there are small changes, it allows to minimize the code which has to be
  changed, written, and read by humans
- Even if code supporting experiments is in trunk, it does not mean it has to
  be used in trunk everywhere, because "experimental branches" are always
  derived from trunk, correct?
- Its always very important to document which is the current most used/maintained
  version - and this is enforced by default ? "2.0" argument usually.

But I agree, I also like

```
foo_2_0 = {
}
foo_2_3 = {
```

   }

so I'd even replace

foo.override { version = "2.3"; }

by foo."2.3" while foo still refers to the default version. (Could be done by
some passthru hackery) - I didn't care enough yet - because I use this code for
experimental experiments most often - such as introducing APC (PHP cache) -
without knowing whether new versions break older PHP versions - thus I'd like
to keep both for the time being. I know its "lazy" - which is sometimes good,
and sometimes bad. Time tells - you do not always know in advance. 

About the naming: Eelco, do you have a better proposal?
