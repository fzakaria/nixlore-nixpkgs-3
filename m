From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Fri, 23 Feb 2018 08:37:18 +0000
Message-ID: <34028.c367944558@nixpkgs.nixlore.dev>
In-Reply-To: <34028@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#issuecomment-367944558
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previous piwik front end login was disabled (almost certainly due to the fact that piwik was removed from /etc/shadow and unix auth requires a unix account, although not sure if the piwik front end uses unix auth).

It does use unix auth when you don't provide a database login password in the setup, and I'm quite sure you tested the unix auth manual part that time back, so your analysis is correct and you were [in this case in the release notes](https://github.com/NixOS/nixpkgs/pull/34028/files#diff-b9d0e11b6636937f743f7cf15695a5c5R273). :slightly_smiling_face:

> I have a clone pre upgrade attempt if you'd like any questions answered/explored further.

If you still have that lying around, you could re-test whether the data directoy move with `mv -T` now works flawlessly on first try without `rmdir` for you as well. Otherwise, this is ready to be merged now! :beers:
