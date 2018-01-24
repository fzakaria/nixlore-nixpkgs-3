From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Complete build on "wide" public cloud?
Date: Wed, 24 Jan 2018 15:42:56 +0000
Message-ID: <30525.c360175794@nixpkgs.nixlore.dev>
In-Reply-To: <30525@nixpkgs.nixlore.dev>
References: <30525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30525#issuecomment-360175794
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a third iteration that's intended to break the dependency on Google Compute Engine:

1. Evaluate `benchmarks.nix` to get the set of evaluations to build in parallel.
2. Build a NixOS image with all prerequisites in the store.
3. Statically partition (shard) the evaluations into *N* subsets.
4. Use NixOps to deploy VMs build1..build*N* to each build one of the subsets.
5. Poll the VMs. If the builds have all finished then recover the results into our nix store. If the VM failed to start - or was killed via preemption - then try to start it again.
6. Finish when each VM has successfully completed its builds.

That should work on any cloud provider supported by NixOps and it should be O(1) rather than O(log N) because the number of VMs is not scaled down prematurely as the queue shrinks.
