From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.1 -> 0.29.0
Date: Mon, 02 Sep 2019 14:37:32 +0000
Message-ID: <67835.c527170232@nixpkgs.nixlore.dev>
In-Reply-To: <67835@nixpkgs.nixlore.dev>
References: <67835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67835#issuecomment-527170232
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mboes I don't see the relation between your comment and my PR (and the python issue detailled inside).

I bisected the regression to this commit c481351 which replaced an hardcoded python path (used to launch python executable in `py_binary`) by the original `SearchPath` function from bazel, which is supposed to look for `python` in the `PATH`.

My understanding is that bazel in nixpkgs is not correctly passing the `PATH` environment variable to the python script runner. For now I'm fixing it by manually injecting `PATH`: https://github.com/tweag/rules_haskell/pull/1065/commits/0882c7c36c6977448914e661cd1b2d5c86e90450

My point of view is that I don't think the current PR have anything to do with the error I'm describing (considering that I can observe the same issue with bazel 0.28.1 from nixpkgs master) and that we can merge this PR independently of #66718 and #66723 and any future work done to work on the python path issue.
