From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] nixos tests often fails due to timeouts, blocking channel updates
Date: Mon, 14 Jan 2019 12:10:05 +0000
Message-ID: <53935.c453984199@nixpkgs.nixlore.dev>
In-Reply-To: <53935@nixpkgs.nixlore.dev>
References: <53935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53935#issuecomment-453984199
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cgroups solution can be setup such that a cgroup can only use dedicated cores of the machine (probably requires a tight integration with nix. Didn't @Mic92 talk about that on NixCon?). Slurm, for example, does this very well for HPC jobs to avoid resource conflicts between jobs on the same machine (CPU + MEM). This would also constrain processes that ignore max-cores and try to run all available cores. Some test routines, for example, that are compiled against OpenMP are somewhat ill-behaved in that way.

Another potential problem causing these timeouts could also be memory over utilization?  A linux system can become unresponsive for quite some time until the OOM killer resolves the problem. Have OOM events been observed on the build machines? 

What about using a setup such that `max-jobs * max-cores = N*numberOfCores`, where N is between 1 and 2. This would avoid a massive over utilization and potentially make the system more reliable. It might lead to under-utilization under some circumstances but it isn't this better than tests that fail randomly? In the end such a setup might even be faster overall than one using`max-jobs * max-cores = numberOfCores^2`?
