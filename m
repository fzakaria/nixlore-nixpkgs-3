From: "seese" <seese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package buildbot is broken on aarch64
Date: Tue, 01 May 2018 17:31:35 +0000
Message-ID: <39819.c385733093@nixpkgs.nixlore.dev>
In-Reply-To: <39819@nixpkgs.nixlore.dev>
References: <39819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39819#issuecomment-385733093
X-GitHub-Login: seese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it is possible to build it on aarch64 with a `docheck = false`. 

What also works is to patch file monkeypatches/__init__.py -> method `patch_testcase_timeout`. 

If `unittest.TestCase.timeout = 5` is changed to the value 120, it installs without problems.

So, what is the best strategy to work around that problem?
