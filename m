From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.1 -> 0.29.0
Date: Tue, 03 Sep 2019 09:29:07 +0000
Message-ID: <67835.c527380967@nixpkgs.nixlore.dev>
In-Reply-To: <67835@nixpkgs.nixlore.dev>
References: <67835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67835#issuecomment-527380967
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's odd, #66718 solved the similar issue for me with bazel 0.28.1. I see how c481351 is related. But, it seems that another change in Bazel 0.29 triggers this issue in combination with c481351.

With bazel 0.28.1 from nixpkgs before or after c481351? I initially thought that the issue was in bazel 0.29, but when I updated rules_haskell to use latest nixpkgs (including bazel 0.28.1 and c481351), I had the same issue.

> Alternatively, did you try extending the defaultShellPath in bazel/default.nix to include the Python interpreter? Bazel seems to assume that python is in PATH. So, maybe that's another solution to the problem. However, I'm not sure how that plays with Python 2 vs. 3.

Not yet, that's indeed a good idea. However I'm afraid of the semantic. The point of c481351 was exactly to avoid an hardcoded python interpreter and instead rely on `PATH` detection, which seems to be the bazel semantic.

I'll try to create a simple reproduction code (i.e.: simpler than rules_haskell) and I'll open a nixpkgs issue. In the meantime I've opened https://github.com/tweag/rules_haskell/issues/1067 which tracks this as a rules_haskell issue and get the same details / conclusion as you did right now. I apologize for duplicate work, I should have put a notification here. I however do agree now that the issue is in nixpkgs and not in rules_haskell.
