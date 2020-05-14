From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Thu, 14 May 2020 06:59:35 +0000
Message-ID: <84072.c628430734@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-628430734
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case it is better to include the patch in the tree, because we do not want the checksum to be incorrect suddenly.

Can you describe the scenario in which you're concerned that the checksum might change?

As @jtojnar observed upthread, we're downloading here from a Git repository. It's not asking the server to generate a Git diff between two files (or trees) -- rather it's downloading the blob that's at a specific path in a specific commit's tree. That blob happens to be a diff, which is of interest to us, but it's not something the server (or the Git repo) knows at all; this isn't a case where the server could decide to tweak the diff format.
