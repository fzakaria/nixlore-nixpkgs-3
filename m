From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Mon, 23 Sep 2019 12:36:45 +0000
Message-ID: <69219.c534079689@nixpkgs.nixlore.dev>
In-Reply-To: <69219@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#issuecomment-534079689
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good, this would be the way I would do it. It also locks iosevka's npm dependencies in 1 build dependency. So when bumping this package, it will be a ceremony to compare the package.json files and re-generate the node-packages. But ofc I recommend using node2nix locally for development. The only wart in this process is the fact that the package-name takes the relative local path, other than that, looks good to me :D
