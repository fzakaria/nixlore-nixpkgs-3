From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: add version 1.9
Date: Mon, 25 Apr 2016 20:54:47 +0000
Message-ID: <14976.c214518637@nixpkgs.nixlore.dev>
In-Reply-To: <14976@nixpkgs.nixlore.dev>
References: <14976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14976#issuecomment-214518637
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh since I'm not changing the version, but adding a new version, I'm not sure how that formatting rule applies. (EDIT: I guess "init at 1.9"...? except I'm not initing. Is `add version 1.9` really that problematic of a commit message?)

While it's certainly possible to just insert the new version of `numpy` in a `packageOverrides` or similar, I'm not sure why we were removing the old version. I personally had trouble getting `scipy` and pandas to pass their unit test suites with the versions of `numpy` and `scipy` that we have in `nixpkgs`. While that may or may not be the case now, it's demonstrably the case that:
- The authors of numpy/scipy/pandas don't seem to place a high premium on backwards compatibility, and so having fixed versions is helpful
- These packages are expensive to build, which makes it helpful to have them in `nixpkgs`
- There are already several versions of `numpy` and `scipy` (and several other libraries) in `nixpkgs`, so it seems like a small cost to add one more

If there's strong opposition to adding another version of numpy, I have a workaround, but I'm struggling to see the major downside to just defining several versions of numpy and letting consumers of nixpkgs choose whichever one they need.

Also I'm not sure why you asked me to create a new PR earlier if you were going to object to it...
