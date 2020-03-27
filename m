From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Fri, 27 Mar 2020 14:53:40 +0000
Message-ID: <83499.c605043901@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-605043901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this information could be used in node2nix as well. Ideally we would not need to commit yarn.lock files to keep the repository smaller. The time it takes to regenerate the shared file is indeed a problem. However for regular users I would prefer if node2nix would implement its own cache to speed up the process. This would than work also for normal npm packages.
