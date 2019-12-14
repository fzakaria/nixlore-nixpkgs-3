From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.12.06 -> 6.18.04
Date: Sat, 14 Dec 2019 07:20:48 +0000
Message-ID: <75569.r332200731@nixpkgs.nixlore.dev>
In-Reply-To: <75569@nixpkgs.nixlore.dev>
References: <75569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75569#pullrequestreview-332200731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
most executables show usage (didn't test them all)
```
[6 built (1 failed), 240 copied (194.9 MiB), 70.9 MiB DL]
error: build of '/nix/store/8h475w2jgvbj88svpig8prbyxq6xkiak-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/75569
2 package failed to build:
python27Packages.root_numpy python27Packages.rootpy

5 package were built:
fastnlo hepmc3 mcgrid root yoda-with-root
```
I'll open up a different PR to fix the packages broken on master
```
builder for '/nix/store/3ljrk9zfagj8zynxicvmz9v8vdfikdli-python2.7-root_numpy-4.8.0.drv' failed with exit code 1; last 10 log lines:
  setting SOURCE_DATE_EPOCH to timestamp 1547045302 of file root_numpy-4.8.0/setup.cfg
  patching sources
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 3, in <module>
      import setuptools
  ImportError: No module named setuptools
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
