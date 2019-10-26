From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: disable flakey memory tests
Date: Sat, 26 Oct 2019 17:48:54 +0000
Message-ID: <72039.c546624880@nixpkgs.nixlore.dev>
In-Reply-To: <72039@nixpkgs.nixlore.dev>
References: <72039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72039#issuecomment-546624880
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the port to stable, you may need to cherry-pick a few commits:
```
$ git log pkgs/development/python-modules/pycurl/default.nix
commit a014874750ab35ceb7dad3adc42bceef3a551029 (HEAD -> fix-pycurl, jonringer/fix-pycurl)
Author: Jonathan Ringer <jonringer117@gmail.com>
Date:   Sat Oct 26 10:44:00 2019 -0700

    pythonPackages.pycurl: disable flakey memory tests

commit 641148260cdde296ea67fea4b6d979bd87d577a8
Author: Jonathan Ringer <jonringer117@gmail.com>
Date:   Thu Oct 17 14:44:05 2019 -0700

    pythonPackages.pycurl: fix tests

commit d5beb9fb5626cd5442ec7549a8960becc48ef192
Author: Mario Rodas <marsam@users.noreply.github.com>
Date:   Thu Aug 22 16:20:00 2019 -0500

    pythonPackages.pycurl: fix build on darwin

```
