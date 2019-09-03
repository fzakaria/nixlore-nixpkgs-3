From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: simplify derivation
Date: Tue, 03 Sep 2019 09:33:20 +0000
Message-ID: <67954.c527382487@nixpkgs.nixlore.dev>
In-Reply-To: <67954@nixpkgs.nixlore.dev>
References: <67954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67954#issuecomment-527382487
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre you also have a performance penalty when using `fetchgit` vs. `fetchFromGitHub`. The second one eventually just fetches a `.tar.gz` with the code, while the first one has to pull the repo and resolve all the deltas, so it tends to get slower and slower, the longer the git history and the bigger the repo.
