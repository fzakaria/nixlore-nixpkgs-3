From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Remove python 2.6
Date: Fri, 10 Jul 2015 05:10:21 +0000
Message-ID: <8733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8733
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2.6 is not receiving security updates [as of October 2013](https://www.python.org/download/releases/2.6.9/). I think it's a bad idea to have insecure software hanging around, so this pull request deletes it.

If people really want to keep it, can we make it impossible to accidentally install, e.g. make it require a iUnderstandPython26IsInsecureButIWantItAnyway config option to be set to true?

Paging @bjornfor as a random person who's touched Python stuff recently. (I'm making this change fairly blindly.)

It looks like cudatoolkit explicitly depends on Python 2.6, but this override has been copied and pasted from version to version. Paging @jb55 as a random person who's modified cudatoolkit stuff.

Paging @geerds who posted on nix-dev about using Python 2.6 last year.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8733
base-commit: 9d67699ae37b915cdf4950123b9e196a9820b70f
