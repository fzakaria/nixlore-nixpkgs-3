From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: apply wrapper to all packages in python.buildEnv extraLibs
Date: Mon, 30 Nov 2015 09:45:04 +0000
Message-ID: <11147.c160576391@nixpkgs.nixlore.dev>
In-Reply-To: <11147@nixpkgs.nixlore.dev>
References: <11147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11147#issuecomment-160576391
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could it be that the infinite recursion occurs because both are named postBuild, and that since I made it a recursive set, that not the argument to wrapper.nix has precedence, but in fact the postBuild that is the attribute of the recursive set? I don't know how Nix handles or should handle this
