From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make pythonPackages self-referential
Date: Fri, 03 May 2013 02:38:29 +0000
Message-ID: <463.c17376069@nixpkgs.nixlore.dev>
In-Reply-To: <463@nixpkgs.nixlore.dev>
References: <463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463#issuecomment-17376069
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at the [linuxPackagesFor set](https://github.com/NixOS/nixpkgs/blob/932dd06f3f9e39a461a687ba94d35fadcf11fb3f/pkgs/top-level/all-packages.nix#L5995) in all-packages.nix for an example of what I think is the right approach. I'm not sure why you're making the package set a nested attribute of python, and I'm not a huge fan of things like https://github.com/garbas/nixpkgs/commit/2de1a035ec44924a0471f63180043c0144260d94#L7L1304 where you replace an explicitly passed dependency with a huge set that contains that dependency. That being said, if in the end it would be possible to remove the 'rec' from python-packages.nix and still have it mean the same thing then I'll be happy.
