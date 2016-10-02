From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sun, 02 Oct 2016 23:36:14 +0000
Message-ID: <19180.c251004066@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-251004066
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'd be cautious of: some gems might expect that the executables of their dependencies are available via `$PATH`. How would you feel about this:
1. Create all the binstubs
2. If `pname` is set, wrap the drv from step 1 in a new drv that symlinks only the corresponding binstubs (basically what some of the existing packages are already doing manually).

Sorry if I'm making things more difficult than might seem necessary; I'd just like to avoid possible confusion down the road, and also make sure that the interface won't likely require changes down the road.
