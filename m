From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Tue, 13 Oct 2020 20:30:16 +0000
Message-ID: <20836.c707991243@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-707991243
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yakman2020 I personally recommend you to read this whole issue (or at least skim over it as there is lots of off topic stuff and lengthy discussions) but I will try to summarize:
There are currently the following security issues discussed here:
- The commit process itself e.g. who can commit! and merge and the trust issues with that
- Probably also indirectly whether master is a protected branch and what are the required things to get a pr merged (minimum required approves, succeeding checks etc. https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-695037310)
- The issue that github patch, diff, tarball, etc urls can reference commit hashes of forks (which is probably the major non-human security issue currently. https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-694966864 contains ideas on how to mitigate this.
  - I would like to add the following: You would probably need to add more parameters to the fetchGit and fetchFromGithub functions to validate the git hashes better, see my comment https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-700646731
- Downgrades to a vulnerable version (when hashes or branches are referenced)
   - Probably more packages should support auto-updates so this is prevented (e.g "updating" from 1.0 to vulnerable 1.1 instead of the shortly after released 1.1.1). This also improves updating efforts which would mean faster updates and quicker fixes (also of security issues)

So I think many of the concerns are still valid (at least to an extent).
