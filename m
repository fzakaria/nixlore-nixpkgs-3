From: "StefanKarpinski" <StefanKarpinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 20 Feb 2018 17:14:33 +0000
Message-ID: <20649.c367049348@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-367049348
X-GitHub-Login: StefanKarpinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's going to be a transition period where the old BinDeps/build-in-repo style is supported but  we want to move fully to a separate binary dependency layer which, if BinDeps2 pans out the way we hope, will just involve downloading pre-built platform-specific shared libraries and putting them in the right location. In short: BinDeps for now but declared in .toml files in the future.

The package garbage collector is still a bit experimental – it works but Pkg3 hasn't really been widely used enough to know how everything should work. I suspect that the default should be that it is automatically invoked periodically when people are doing package operations. But that should be configurable and it is certainly reasonable that it wouldn't try to clean up read-only locations.
