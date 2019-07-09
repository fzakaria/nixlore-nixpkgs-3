From: "brixen" <brixen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Tue, 09 Jul 2019 02:38:21 +0000
Message-ID: <64457.c509464085@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-509464085
X-GitHub-Login: brixen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zacts thanks for starting this!

@manveru hey! I was surprised to find you here!

A couple notes about building:

1. We really really _really_ want to remove the Ruby dependency, and that's part of the reason I created `build.sh`, which for will forward everything along, so if you use it, you'll be future-proofing the recipe, but we can always assist with changes;
2. By really really want to remove Ruby, I mean that there will be zero need for Ruby to build Rubinius, and that has already been started, which means that to bootstrap Rubinius requires an existing CodeDB archive. The release tarballs contain it, so that shouldn't be a problem. But if there's some testing phase, etc. that doesn't use the tarball, the process will need a network connection (something other package managers frown upon);
3. It's unlikely that `configure` will remain, but a first step will likely be converting `configure` to shell. Again, using `build.sh` (even though it's literally a shell of a shell right now) is going to be better;
4. There are other shell scripts in the `./scripts` directory that may need to run, so beware those shebangs.

Is there anything I can help with?
