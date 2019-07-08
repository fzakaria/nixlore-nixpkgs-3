From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2.7-suds-jurko-0.6 broken by recent update of pluggy
Date: Mon, 08 Jul 2019 10:34:51 +0000
Message-ID: <64440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64440
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python27Packages.suds-jurko` fails its test suite in current versions of `master` and therefore no longer compiles. According to `git bisect`, the commit that broke the build is aad6f1ca903a82be5b0a5f0d267b3abd801834ef from @marsam:

~~~
commit aad6f1ca903a82be5b0a5f0d267b3abd801834ef
Author: Mario Rodas <marsam@users.noreply.github.com>
Date:   Fri May 24 20:00:00 2019 -0500

    pythonPackages.pluggy: 0.8.1 -> 0.11.0
~~~

`python2.7-suds-jurko-0.6` is a dependency of `python2.7-pytest-3.10.1`, so this build failure breaks quite a few packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64440
