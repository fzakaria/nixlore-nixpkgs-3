From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: lua package - Lmod
Date: Wed, 07 Dec 2016 14:43:02 +0000
Message-ID: <20842.c265464437@nixpkgs.nixlore.dev>
In-Reply-To: <20842@nixpkgs.nixlore.dev>
References: <20842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20842#issuecomment-265464437
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp True, I also see `nix-shell` as a possible solution but one with a bigger overhead for the user at least as it is and without some extra simplification layer on top.

The two main obstacles I see have to do with usability and setup:
* Need to learn how to write nix expressions to obtain the combination of software/libraries required.
* Need to have a way to contact the nix-daemon on each computing node (in cluster environments). Nix is not setup in each machine individually but on a remote (shared) disk - this was not setup by cluster admins and lives in a custom /path/to/share/nix location.

On the other hand, you can already find collections of Lmod recipes that integrate with most systems and work well in cluster environments.
My plan is to use lmod to easily activate and deactivate specific softwares, not all provided by nix (at least at the moment).
