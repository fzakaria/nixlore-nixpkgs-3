From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: Only build bootstrap tools when their system is supported
Date: Thu, 19 Jan 2017 15:32:30 +0000
Message-ID: <21971.c273807210@nixpkgs.nixlore.dev>
In-Reply-To: <21971@nixpkgs.nixlore.dev>
References: <21971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21971#issuecomment-273807210
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They surely do, @copumpkin! The only jobs in the `jobs` set is set by `} // (mapTestOn ((packagePlatforms pkgs) //` except for the bootstraps. With the bootstraps hard-coded in to the attrset it puts it in to the queue but can never be built. A separate problem `unstable` can't be built, due to references to darwin packages... 

which makes me wonder if I should make my own release.nix, but if this is true, why have the supportedSystems at all?
