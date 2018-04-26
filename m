From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 15:53:55 +0000
Message-ID: <39515.c384693324@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-384693324
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't really like this overrides.nix since that that puts the attributes for foo and foo-light into different locations

And that's partly by design. IMO very few people outside of maintainers are even going to know that foo-light exists. Every once in a while "foo-light" will make its way into another package as a dependency which seems dangerous to me. Sometimes this makes sense but very rarely will a package ask for "foo-light" - they just want "foo". Occasionally a package will require a specific feature of foo (for instance GTK compiled with X11) and in those cases I'd prefer we override GTK as needed instead of introducing another unintuitive attribute name like gtk-with-x11, or gtk-with-x, or gtk-x11, etc..

> IMHO there are clear benefits of these foo-light packages over foo.override { enableBar = false; },
namely that using the explicit attributes guarantees that Hydra has built it. Also it should be more future-proof, as in if foo gains a new large dependency (say a enableBaz ? true) whoever adds enableBaz can at the same time add a enableBaz = false; to `foo-light, instead of having the user find out later why their package became bloated again.

I guess in my thinking behind this you should always assume that foo is the light version of the package. If you depend on a certain feature then you should specify it in an override. You can still put it in overrides.nix if you need it to be built by Hydra though.

I definitely want to encourage good behavior in Nixpkgs. Some overrides are arguably okay to leave in all-packages.nix but there so many are ugly names that it gets very inconsistent. For instance, all of these refer to the "full" version of a package:

- ```imagemagickBig```
- ```mercurialFull```
- ```quodlibet-full```

The fooFull style is the most common but it's inconsistent enough to get annoying.
