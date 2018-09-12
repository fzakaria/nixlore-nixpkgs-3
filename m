From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Wed, 12 Sep 2018 02:02:57 +0000
Message-ID: <45960.c420486637@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-420486637
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone seeing issues with `uv-errno.h: No such file or directory` or similar during this ZHF egg^W bug hunt, libuv moved their headers around in the 1.20 → 1.21 transition. It probably broke more things than what I found.

 * PR that changed libuv, https://github.com/NixOS/nixpkgs/pull/42986 (for reference)

Right now I see that `nixpkgs.lispPackages.cl-libuv.x86_64-linux` `nixpkgs.lispPackages.wookie.x86_64-linux` is having issues, pinging @7c6f434c for a lisp ecosystem update?

* * *

EDIT: hijacking comment. The last evals all still have over 100 builds running, so [here's a late run of yesterday's report](https://gist.github.com/samueldr/36fb84532a1c514b29e845f49c24ed10). I will generate it in the morning if it's done or close to done.
