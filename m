From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Fri, 11 Mar 2016 21:24:08 +0000
Message-ID: <13819.c195560954@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195560954
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm 

Hey, thanks for taking a look at this :).

> Is this will only work for github repos? What we should do with projects hosted on bitbucket and others then?

As this stands, this just attempts to factor out the GitHub repos, as they represent the overwhelming majority of Go packages (there are only 4 non-GitHub packages, while there are 344 GitHub packages). I would also be fine with extending this to support other hosts, and I'm open to suggestions for how to do so (i.e. what should `go-packages.json` look like?).

> How can we handle projects that specifies revisions of its dependecies with tools like godep or glide (eg. vault)?

That's actually something that I think needs to be discussed. For big projects that use `godep` to vendor their packages (and there will likely be more vendored projects when 1.6 lands in the next, due to the [experimental vendoring system](https://docs.google.com/document/d/1Bz5-UB7g2uPBdOx-rw5t9MxJwkfpx90cqG9AFL0JAYo/edit) being turned on by default).

Personally, _within the context of Go packaging_, I feel a **_lot**_ more comfortable using the vendored packages, as they have been vetted by the authors. I greatly appreciate your work on `go2nix` for this reason.  However, despite my personal feelings on the matter, this PR attempts to address the problem of managing a single set of non-vendored packages - the reason being that I think (or at least thought) that getting something like this accepted would be more likely than getting a whole bunch of vendored packages into Nixpkgs (I figured at some point that would raise some red flags, and then we'd be stuck waiting to hear about how to package really important things like `hologram`, `vault`, `packer`, etc...).

**_So some questions remain:**_
- What are the guidelines for packaging Go stuff?
- If upstream vendors their dependencies, do we provide a package separate from e.g. `go-packages.nix`?
- Do we _not_ use vendored dependencies?

Personally, this makes sense to me:
- If an app provides vendored dependencies, use `go2nix` to generate a package containing the entire closure, and expose that in `all-packages.nix`.
- For _all go projects_ provide a unified set of packages that build - and hopefully work - together.

Whatever we do, I think we must keep in mind that [the perfect is the enemy of the good](https://en.wikipedia.org/wiki/Perfect_is_the_enemy_of_good). The Go community have yet to settle on any meaningful packaging/versioning story, and given the built-in support for vendoring coming up in Go 1.6, I doubt that's going to change any time soon.
