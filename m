From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] pythonPackages: update setuptools, many updates and fixes
Date: Fri, 22 Jan 2016 18:01:27 +0000
Message-ID: <12552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12552
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I intended to update only a few packages, but due to all sorts of dependencies this PR got a bit bigger than planned. The reason why this PR is so large is that setuptools had to be upgraded which had a sizeable fall out.

Important changes:
- setuptools is upgraded from 18.2 to the latest, 19.4. Since 18.4,  setuptools will always try to run tests. This can cause lots of vague errors (often ImportError) during checkPhase. See #12565 for more. On the somewhat positive side, this helps us to detect false positives, i.e. packages that used to pass the tests but now don't because the test runner was simply not invoked correctly.
- pep8 and flake8 now support Python 3.5
- twisted is now version 15.5. The old 11.1 is available as twisted_11.
- xray has become xarray, since upstream changed their name.
### Progress on Hydra

https://headcounter.org/hydra/jobset/iElectric/python-wip/evals

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12552
base-commit: 94b8871938183c2f150628d29a74feb387285910
