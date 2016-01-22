From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.7.5 -> 0.8.6
Date: Fri, 22 Jan 2016 12:22:38 +0000
Message-ID: <12533.c173903730@nixpkgs.nixlore.dev>
In-Reply-To: <12533@nixpkgs.nixlore.dev>
References: <12533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12533#issuecomment-173903730
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this the same set of points that applies anywhere though? You could say the same about the python ecosystem or any of the other ones we package. There are pros and cons to the two approaches but my usual fear is that you then lose out on fixes to libraries. For example assume one thing needed extensive patching to work under Nix, then any project depending on it now needs to figure out the issues every time, rather than once. Same with security updates to dependencies. In short, doing the ruby thing feels kind of un-distro-like to me. 

> On Jan 22, 2016, at 04:42, zimbatm notifications@github.com wrote:
> 
> I don't know. The more packages we add, the harder it's going to be to find a common set of working repositories. My guts tells me that we should rather follow the ruby approach and have a set of dependencies per project.
> 
> In this case for example the version of aws-sdk-go that packer uses is more recent than the one in go-packages because they have changed some of the interfaces.
> 
> What seem to be happening with the other hashicorp projects is that they add a Godeps/Godeps.json file that lists the whole set of dependencies with the exact revision. We can easily transform that into a nix expression. Bug report is also going to be easier if we use the same versions as everyone.
> 
> ―
> Reply to this email directly or view it on GitHub.
