From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Wed, 28 Aug 2019 12:12:04 +0000
Message-ID: <63103.c525716862@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#issuecomment-525716862
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running all the NixOS tests, it took a while because I couldn't figure out hydra and I had to use nix-build. Of all the tests in nixos/tests/all-tests.nix the only failures were:

|  package            |  cause
|:-------------------:|:--------------------
| beegfs              | unfree license
| ~buildbot~            | ~**unknown**~
| ceph                | broken package
| graphite            | insecure package
| hocker-fetchdocker  | broken dependency
| mathics             | broken package
| osquery             | broken package
| paperless           | [unrelated](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.paperless.x86_64-linux)
| powerdns            | package tests failure
| taskserver          | [unrelated](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.taskserver.x86_64-linux)
| tinydns             | [unrelated](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.tinydns.x86_64-linux)
| xmonad              | timed out, [unrelated](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.xmonad.x86_64-linux)

The **unknown**s should be investigated.
