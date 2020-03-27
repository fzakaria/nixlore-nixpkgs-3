From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Fri, 27 Mar 2020 14:47:07 +0000
Message-ID: <83499.c605040390@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-605040390
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One doubt I have is the time it would take to regenerate this shared file. yarn2nix can take the yarn.lock file and extract most information from it, including the hashes, so it does _not_ have to fetch everything. When trying to add things to nodePackages, it took a very long time to fetch all packages.

Would it be possible to write a utility that can use package-lock.json and yarn.lock files to generate this combined file in a small amount of time?
