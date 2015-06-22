From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added popcorntime package
Date: Mon, 22 Jun 2015 21:24:34 +0000
Message-ID: <8423.c114265657@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114265657
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, before finding bower2nix, I experimented with using bower inside a
builder (like fetchgit etc use). You can just place a sha256 next to it to
be sure you've retrieved what you expected. It's then up to bower to always
retrieve the same files. This could be really handy, not just for bower.

The downside is that it becomes one big package of files (from multiple
bower packages). Not reusable nor efficient when done by many people
multiple times, but for packages like these, yes, it doesn't really matter
anyway.

On Mon, Jun 22, 2015, 22:59 Jaka Hudoklin notifications@github.com wrote:

> I'm sometimes concerned with purely deterministic aspect of nix, I would
> like to have some packages like this to have an option to fetch sources non
> deterministically. Making all these hacks to build package is not really
> nice and rather makes everything more fragile.
>
> V pon., 22. jun. 2015 9:49 pop. je oseba Bob van der Linden <
> notifications@github.com> napisala:
>
> > @bjornfor https://github.com/bjornfor I started with the source, went
> > to binary and after that finished the source. It might be useful to know
> > the issues I ran into when packaging the source version:
> >
> > Grunt wanted its 'grunt' packages in the local node_modules. I'm not sure
> > why this requirement is there (probably precaution for version
> > differences)
> > and I couldn't find a nice way to allow the global packages to be used.
> > So
> > I made a workaround for that (make an environment of grunt, link
> > node_modules of the environment locally).
> >
> > Then there were problems with bower giving errors for not being able to
> > write to its locally installed packages (.bower.js specifically). This is
> > because bower copies the packages from the bower.nix environment and also
> > copies the permissions. The permissions are read-only for everyone
> > (including owner). So after that, bower couldn't write its own copied
> > files. (bower/bower#1192 https://github.com/bower/bower/issues/1192)
> >
> > Now I got PopcornTime to build with a directory of files and a nw
> > wrapper.
> > It somehow gave Javascript errors though. Apparently there was a problem
> > with airplay-js, which used dependencies that weren't defined in its
> > package.json, but were defined in PopcornTime's package.json. This is
> > only
> > a problem when each package is in its own directory, like NixOS has, but
> > isn't a problem when packages are bundled into a local node_modules. I
> > opened a PR for this issue here:
> > https://git.popcorntime.io/mirrors/node-airplay-js/merge_requests/1.
> > Hopefully it'll be merged.
> >
> > Then there were Javascript errors because bower2nix missed a few
> > dependencies. I think bower2nix doesn't retrieve packages recursively,
> > but
> > I'm not 100% sure. I still need to figure this one out, but since
> > bower2nix
> > isn't used in nixpkgs, I don't know if it's worth the effort.
> >
> > Lastly I had trouble with the video player not showing up due to the
> > missing libffmpegsumo.so in combination with not concatenating nw and the
> > zipped directory into one file.
> >
> > So yea, the binary isn't a bad way to go. Building from source was quite
> > a
> > pain indeed. Future updates could give trouble as well.
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114236529.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114260712.
