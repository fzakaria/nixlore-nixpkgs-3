From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 19:31:54 +0000
Message-ID: <44217.c408982860@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-408982860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I finally figured out that I just needed to patch `src/libide/meson.build` to replace `pkglibdir` with `pkglibdir_abs` instead of messing around with changes to the `gobjectIntrospection` package.

Sounds good.

> This build works okay for me except that Builder seems to carefully clear the environment before running build steps, which is a behavior that I think needs to be patched somehow. I'm not sure how yet.

What do you mean?

> In particular, I'm more fond of my approach of passing the Nix value `python3.libPrefix` (which currently evaluates to "python3.6") in as a Meson config option rather than substituting `python3.sitePackages` into a patch. One advantage is that I think my patch could be accepted upstream, possibly with whitespace changes. Also it doesn't run a Python command whose result it then ignores.

I am all for it if upstream accepts it.

> #33270 also patched all the plugins to use hard-coded paths, which is a very invasive patch, and difficult to verify that it's correct. I see what problem that exists to solve, but I'm wondering if there's an easier way... If that's the best we can do, it's probably not hard to apply that patch to my branch too.

I like to make everything explicit in patches because they make it easier to track changes but I agree that there are downsides. Instead of patch, we could also use something like `gappsWrapperArgs+=(--prefix PATH : "${stdenv.lib.makeBinPath [ meson ninja … ]}")`.

> My suspicion is, though, that upstream Builder should do a better job of handling per-project environment variables, possibly by supporting tools like https://direnv.net/ (or nix-shell directly). Then if you want to use a particular plugin with a particular project, you'd include that plugin's dependencies in your project's environment. That should help keep the closure for Builder be not quite so huge...

We could make the binpath overridable and have a `gnome-builderLight` package that would set it to empty list.
