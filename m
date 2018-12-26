From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyflame: fix the build on machines with kernel.yama.ptrace_scope > 0
Date: Wed, 26 Dec 2018 17:48:01 +0000
Message-ID: <52828.c450000202@nixpkgs.nixlore.dev>
In-Reply-To: <52828@nixpkgs.nixlore.dev>
References: <52828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52828#issuecomment-450000202
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the policy of nixpkgs is to minimize downstream or inline patches. 
You should probably use fetchpatch to get the patch in 9dedbfc (we don't have to wait for upstream to merge the PR, the only important thing is that the url for patches is stable).
Maybe, as you mentioned, disabling the tests when ptrace is restricted would be worth a PR to upstream, and here again we can fetchpatch the PR even before it is merged. But I grant you that it is a matter of opinion.
In any case, thanks :)
