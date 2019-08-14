From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Wed, 14 Aug 2019 00:16:49 +0000
Message-ID: <66469.c521055814@nixpkgs.nixlore.dev>
In-Reply-To: <66469@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#issuecomment-521055814
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I bumped the commit and added the `unstable-` prefix. For what it's worth, the `version = "YYYY-MM-DD"` form seems to dominate in nixpkgs, although there's probably a fair number of packages that use that versioning scheme for stable releases, and I personally think it makes the most sense when considering packages for which a version from VCS isn't necessarily viewed as inherently unstable:
> 
> ```
> [emily@yukari:~/etc/nixos/extern/nixpkgs]$ rg 'version *= *"\d{4}-\d{1,2}-\d{1,2}"' | wc -l
> 876
> 
> [emily@yukari:~/etc/nixos/extern/nixpkgs]$ rg 'version *= *"\d{4}\.\d{1,2}\.\d{1,2}"' | wc -l
> 170
> 
> [emily@yukari:~/etc/nixos/extern/nixpkgs]$ rg 'version *= *"unstable-\d{4}-\d{1,2}-\d{1,2}"' | wc -l
> 127
> ```

It's likely you'll find more entries in `name` for `unstable` along with the date in `version` since `pname` just happened recently.
