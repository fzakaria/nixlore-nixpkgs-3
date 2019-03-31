From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 5.0 -> 5.3.1
Date: Sun, 31 Mar 2019 01:05:24 +0000
Message-ID: <58528.c478302487@nixpkgs.nixlore.dev>
In-Reply-To: <58528@nixpkgs.nixlore.dev>
References: <58528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58528#issuecomment-478302487
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji It's a good question and a good point. I've taken a quick look and this is what I've done:

* I've bumped the "bugfix" versions of `gradle_4_10` and `gradle_3_5`
* Instead of introducing `gradle_5_0`, I've bumped `gradle_latest` all the way from 5.0 to 5.3.1
* I've identified which nixpkgs are consuming the named gradle versions. Only `gradle_2_14` and `gradle_4_10` are unused by nixpkgs.
* `gradle_2_5` is consumed by packages called `jd-gui` and `mxisd`. If these are updated, then I feel that it might be appropriate to remove both `gradle_2_5` and `gradle_2_14`.

Thoughts?
