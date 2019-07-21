From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get in contact with Valve (Steam developers)
Date: Sun, 21 Jul 2019 15:42:46 +0000
Message-ID: <63837.c513564989@nixpkgs.nixlore.dev>
In-Reply-To: <63837@nixpkgs.nixlore.dev>
References: <63837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63837#issuecomment-513564989
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly nothing so far.

My complete e-mail, for openness sake:

> Hello,
> 
> I'm one of current NixOS [1] maintainers responsible for our Steam support. We
> are a distribution built around Nix, a functional package manager with an unique
> way of doing things. Following your shout-out in [2] I wanted to reach out on
> behalf of other NixOS maintainers to describe how we implement Steam support and
> offer feedback.
> 
> In [2] you mentioned that you consider light containerization as a possible way
> forward for Steam - we've actually been doing this for many years already ;).
> Our distribution is mostly not FHS-compliant - we don't have usual /usr, /bin,
> /lib etc. So for running Steam we dynamically create a container which emulates
> an FHS distribution with packages from NixOS linked at expected places. This is
> completely transparent to user - they just run `steam` and it works. There's no
> measurable performance hit and practically no additional storage space is needed
> -- we use symlink farms for that.
> 
> We also build our own Steam Runtime with some packages replaced by our
> versions for better experience - for example libpulseaudio, vulkan-loader and
> several others. It is linked into this container and provided for Steam via
> STEAM_RUNTIME environment variable. Users can set package options to add more
> packages to the container, switch out parts of the runtime and do more
> customization if needed.
> 
> Finally we offer `steam-run` tool for our users which runs any piece of
> software in a container on top of Steam Runtime. This is mostly used for running
> games from third-party game stores.
> 
> Since our initial implementation of the container infrastructure so far Steam
> works great on our distribution if I can say so myself. Our main (small) pain
> point currently is packaging Steam Runtime. Nature of Nix requires all package
> sources to be completely deterministic. We have a script which generates a
> package using metadata from steamrt deb repository [3]. This meta-package [4] is
> locked onto fixed versions of all packages at a given point of time. It
> downloads all .deb files, unpacks and merges them. We also don't have any
> separation of binary packages vs their sources - all packages are provided as
> so-called Nix expressions which are somewhat similar to package descriptions in
> other distributions. Instead we use caching: the package manager hashes the full
> package description and checks if there is a prebuilt package with this hash on
> our binary cache service which continuously builds packages. Finally, we have a
> policy of not caching unfree software - because of license concerns and because
> it doesn't bring any benefits. The package manager will transparently "build"
> such a package for a user which for unfree software usually means it'll just
> download and extract several binaries from official websites.
> 
> That brings us to the pain point itself - when upstream (Valve) updates packages
> in steamrt repository they immediately remove older versions of these packages,
> which makes them inaccessible for our users trying to install Steam. Currently
> we solve this with mirroring, and the one who operates the mirror (me) updates
> it from time to time. It'd be great if old versions of packages were too
> available in the upstream repository - it would ease maintenance on us because
> anyone could then regenerate the package and push the update without worrying
> about a mirror. Another way would be to use a pre-built versioned Steam Runtime
> available somewhere, with old versions also retained. Maybe there is actually
> one?
> 
> That concludes the description of our current state of the art. I'm interested
> in a general feedback to our approach and maybe some ideas concerning old
> steamrt packages. Allow me also to say "thank you" to the great team who
> made Linux gaming such a pleasurable experience. Keep up the good work!
> 
> 1: https://nixos.org/
> 2: https://steamcommunity.com/app/221410/discussions/0/1640915206447625383/
> 3: http://repo.steampowered.com/steamrt/
> 4: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/runtime-generated.nix
> 
> -- 
> Nikolay.
