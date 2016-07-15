From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] travis: split build into matrix of 3
Date: Fri, 15 Jul 2016 15:03:44 +0000
Message-ID: <16563.c232976555@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-232976555
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, if we encrypt it, the variable will only be available to "trusted" builds. That excludes PR from a fork of nixpkgs which is what 99% of PRs to nixpkgs are. I decided to just make an account @nixtravis and create that personal token without any of the scopes so the damage done from it being public should be close to 0.

Without the API token, you get 60 requests/hour for each IP address. I think because Travis shares IP addresses it's hitting it much faster. Each GitHub token should get 6000 requests/hour so I think we should be okay sharing one for all Travis builds. We only need those when Nox builds pull requests so it shouldn't be an issue.
