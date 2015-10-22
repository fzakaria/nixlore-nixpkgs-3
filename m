From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python packages updates: numpy, scipy, scikit-learn, pyflakes
Date: Thu, 22 Oct 2015 14:01:27 +0000
Message-ID: <10255.c150233165@nixpkgs.nixlore.dev>
In-Reply-To: <10255@nixpkgs.nixlore.dev>
References: <10255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10255#issuecomment-150233165
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the run @domenkozar 
I had added some additional commits to this PR before Hydra did its work. The results can be seen at
http://hydra.nixos.org/eval/1227283?compare=trunk#tabs-now-fail

About the fails:
- scikitlearn: i686 fails, these are upstream issues (https://github.com/scikit-learn/scikit-learn/issues/5534)
- xray: 0.6.1 should be compatible with numpy 1.10 and Python 3.5. Let's update xray
- tables: pytables is already an older version, could use an update. Not sure whether it solves the fails
- pandas: 1 test fails with Python 2.7. Seems to be datetime related again. These issues are often do not arise when they perform their own tests with Travis.
- swiften: failure seems to be unrelated. Any idea @Twey ?
- x42-plugins: seems unrelated
- ocropus: guess this is not yet numpy 1.10 compatible @domenkozar 
- musescore: unrelated, see #8111
- reflex-transformers: haskell, guess it's unrelated
- ceph-git: lack of memory, disregard result

I would like to add to this PR version updates of Pandas (#10296), PyTables and xray. Furthermore, I suggest we disable i686 tests for scikit-learn (@garbas) since upstream does not seem to be that much interested in i686.
