From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: use $NIX_BUILD_CORES for each of the crates
Date: Thu, 28 Mar 2019 17:35:33 +0000
Message-ID: <57936.c477698214@nixpkgs.nixlore.dev>
In-Reply-To: <57936@nixpkgs.nixlore.dev>
References: <57936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57936#issuecomment-477698214
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a tradeoff that you have to make yourself. One simple solution would be to always have `numCores = buildCores * buildJobs`. Then you can have up to the maximum number of cores used during the build but not more. If all of your builds only run on a single core you are ofc wasting resources. It mostly depends on the machine, the builds you are running, etcpp.. 

Oversubscribing should not be that bad with decent scheduling. That is a completely different research topic..
