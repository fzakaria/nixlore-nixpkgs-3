From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg21: 2.1.14 -> 2.1.15
Date: Thu, 25 Aug 2016 10:19:39 +0000
Message-ID: <17986.c242341565@nixpkgs.nixlore.dev>
In-Reply-To: <17986@nixpkgs.nixlore.dev>
References: <17986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17986#issuecomment-242341565
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I did not see it on staging (only checked master, and PRs).

There was a comment on the derivation source: 

```
# gpgsm-linking is fixed by commit (c49c43d7) in the gnupg master branch;
# fix-gpgsm-linking.patch should be dropped after gnupg 2.1.15 is released
patches = [ ./fix-gpgsm-linking.patch ];
```

447207d do not seem to remove it. Locally, master + 447207d cherry-picked fails to build (patch cannot apply). Maybe this should be updated on staging (and then this PR closed).

cc @fpletz
