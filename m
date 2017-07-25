From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Tue, 25 Jul 2017 22:26:58 +0000
Message-ID: <27106.c317891425@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-317891425
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looks like `ryu` was the last of it. This is what `nox-review wip --against master` runs after commit 05d661a:
```
nix-build -A electrum -A python36Packages.sqlobject -A python27Packages.sqlobject -A python36Packages.FormEncode -A python36Packages.pysideShiboken -A python36Packages.spyder -A python36Packages.python-etcd -A python27Packages.email_validator -A python36Packages.pyside -A python36Packages.ansible -A ntfy -A python27Packages.ansible -A python27Packages.ansible_2_2 -A dkimpy -A electrum-dash -A python36Packages.ansible_2_2 -A python36Packages.ukpostcodeparser -A python27Packages.faker -A python27Packages.python-etcd -A python36Packages.dns -A hash-slinger -A python27Packages.sipsimple -A neutron -A dd-agent -A python27Packages.sleekxmpp -A python27Packages.dns -A python27Packages.ntfy -A python36Packages.faker -A python27Packages.ansible_2_1 -A ansible -A python27Packages.ukpostcodeparser -A python36Packages.ntfy -A electrum-ltc -A cli53 -A python27Packages.dkimpy -A blink -A python27Packages.ansible2 -A python27Packages.FormEncode -A kargo -A python27Packages.ryu -A python36Packages.ryu -A python36Packages.dkimpy -A mailman -A errbot -A python36Packages.sleekxmpp -A python27Packages.ansible_2_3 -A python36Packages.email_validator -A python36Packages.pysideTools -A python36Packages.ansible_2_1 .
```
without `cli53`, `neutron`, and `ryu`:
```
nix-build -A electrum -A python36Packages.sqlobject -A python27Packages.sqlobject -A python36Packages.FormEncode -A python36Packages.pysideShiboken -A python36Packages.spyder -A python36Packages.python-etcd -A python27Packages.email_validator -A python36Packages.pyside -A python36Packages.ansible -A ntfy -A python27Packages.ansible -A python27Packages.ansible_2_2 -A dkimpy -A electrum-dash -A python36Packages.ansible_2_2 -A python36Packages.ukpostcodeparser -A python27Packages.faker -A python27Packages.python-etcd -A python36Packages.dns -A hash-slinger -A python27Packages.sipsimple -A dd-agent -A python27Packages.sleekxmpp -A python27Packages.dns -A python27Packages.ntfy -A python36Packages.faker -A python27Packages.ansible_2_1 -A ansible -A python27Packages.ukpostcodeparser -A python36Packages.ntfy -A electrum-ltc -A python27Packages.dkimpy -A blink -A python27Packages.ansible2 -A python27Packages.FormEncode -A kargo -A python36Packages.dkimpy -A mailman -A errbot -A python36Packages.sleekxmpp -A python27Packages.ansible_2_3 -A python36Packages.email_validator -A python36Packages.pysideTools -A python36Packages.ansible_2_1 .
```
and that passes.

Note that the Travis build fails on `cli53`. If anyone else can confirm `cli53` is broken on master, then I think this is ready to merge (maybe after marking `cli53` as broken).
