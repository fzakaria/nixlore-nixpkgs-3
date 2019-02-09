From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: remove version check
Date: Sat, 09 Feb 2019 01:32:14 +0000
Message-ID: <55455.c462000379@nixpkgs.nixlore.dev>
In-Reply-To: <55455@nixpkgs.nixlore.dev>
References: <55455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55455#issuecomment-462000379
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the version check might be a bit too strict for patch-level updates but removing it maybe won't help for major version jumps of slurm.
By removing the check we also bypass the QA of pyslurm.
I am not convinced that just removing it is the best solution.

Maybe @giovtorres can give some more insight, why pyslurm uses this version check the way it does?

> I agree this check is a pain and often useless, but why not just bump `slurm` and `pyslurm` atomically in PRs, as upstream intends? NixPkgs is ideally suited to be able to do this without too much hassle.
You mean upgrading both packages at the same time?
