From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `nix.maxJobs` to "auto" fails with "cannot compare a string with an integer"
Date: Fri, 25 Jan 2019 17:13:06 +0000
Message-ID: <50623.c457645425@nixpkgs.nixlore.dev>
In-Reply-To: <50623@nixpkgs.nixlore.dev>
References: <50623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50623#issuecomment-457645425
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this temporarily by setting `nix.nrBuildUsers` to some number manually. From the trace it seems like although `maxJobs` can be `"auto"`, `nrBuildUsers` is taking its cues from `maxJobs` and it doesn't like `"auto"`
