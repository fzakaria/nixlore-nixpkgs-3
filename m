From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.7.5 -> 0.8.6
Date: Fri, 22 Jan 2016 09:42:49 +0000
Message-ID: <12533.c173862766@nixpkgs.nixlore.dev>
In-Reply-To: <12533@nixpkgs.nixlore.dev>
References: <12533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12533#issuecomment-173862766
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. The more packages we add, the harder it's going to be to find a common set of working repositories. My guts tells me that we should rather follow the ruby approach and have a set of dependencies per project.

In this case for example the version of aws-sdk-go that packer uses is more recent than the one in go-packages because they have changed some of the interfaces.

What seem to be happening with the other hashicorp projects is that they add a Godeps/Godeps.json file that lists the whole set of dependencies with the exact revision. We can easily transform that into a nix expression. Bug report is also going to be easier if we use the same versions as everyone.
