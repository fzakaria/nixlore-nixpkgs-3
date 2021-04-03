From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Sat, 03 Apr 2021 19:09:39 +0000
Message-ID: <20649.c812912488@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-812912488
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build system is working ok, with a few problems
1. packages are precompiled twice, once during build and once again when the user import the package, and
2. packages are not deterministic (but that's a more a Julia problem indeed)
3. It relies on the existence of Project.toml (which some old packages do not have, for which we have a procedure that creates that file but increases a bit the maintenance burden)

(1. can probably be fixed, I just to have to find some time to look at it. I also made some progress on 3 [here](https://github.com/JuliaLang/julia/issues/34753) but I'm stuck and nobody gave me support :disappointed: )

However, if anybody is willed to have give a try, I guess it's worth it (packages are working and it should also be pretty straightforward to write an importer for them).

(but I switched to guix so I'm sorry I won't be able to add the build system myself)
