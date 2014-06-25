From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go package support
Date: Wed, 25 Jun 2014 15:48:09 +0000
Message-ID: <3080.c47120036@nixpkgs.nixlore.dev>
In-Reply-To: <3080@nixpkgs.nixlore.dev>
References: <3080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3080#issuecomment-47120036
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 25/06/2014 17:41, Emery wrote:

> I'm working on building pure Go libraries and programs with nixpkgs,
> and this isssue is to solicit input from anyone who is interested.
> 
> I am able to build simple libraries and programs but it starts to
> loose purity and break as inter-library dependecy increases.
> 
> I've based 'buildGoPackage' and 'goPackages' on 'buildPerlPackage' and
> 'perlPackages'. I had looked at 'pythonPackages' but perl was a
> simplier base to work from.
> 
> It was easy to write much of the logic in shell but I plan to move
> what I can back into nix.
> 
> Many Go libraries are shipped with other similar but atomic libraries
> in a repository, and I have contemplated spliting sublibraries into
> |outputs|, but doing that might not gain anything because Go is static
> linked, and libraries in use can be garbage collected anyways. Either
> way, splitting go packages into different outputs can be done without
> much effort.
> 
> I would also like to have buildGoPackage automatically exress |src|
> for packages with 'code.google.com/p/' and 'github.com' prefixes on
> their Go import path. I'm assuming there is more automation that can
> be done, and I haven't looked at what perl does about that yet.
> 
> My base implentation is at ehmry@44338d8
> https://github.com/ehmry/nixpkgs/commit/44338d88bf9b7796fd63c693c1acde49578acbeb.
> Run |nix-build -A goPackages| to see it work.
> 
> I have a utility at ehmry@a2eaabe
> https://github.com/ehmry/nixpkgs/commit/a2eaabec15c1c32c8e95e7822b5669191fb94ee2.
> Run |nix-build -A cjdcmd-ng| to build.
> 
> Great work. However static linking is bad, what about this?
> http://golang.org/doc/install/gccgo It seems it's able to dynamic link
> binaries. If there's a remote possibility to have dynamic linking, it's
> better to investigate the possible solutions in my opinion.
