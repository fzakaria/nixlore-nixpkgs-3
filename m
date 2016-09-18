From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98bin=E2=80=99_missing_when_upgrading_to_l?= =?utf-8?q?atest_unstable?=
Date: Sun, 18 Sep 2016 20:03:05 +0000
Message-ID: <15036.c247872410@nixpkgs.nixlore.dev>
In-Reply-To: <15036@nixpkgs.nixlore.dev>
References: <15036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15036#issuecomment-247872410
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this problem is still around, and it is to do with `hunspellWithDicts`. The error message is shorter now:

```
$ nix-env -iA g.everything --show-trace
replacing old ‘everything’
installing ‘everything’
error: while evaluating the attribute ‘pkgs’ of the derivation ‘everything’ at /home/james/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating anonymous function at /home/james/nixpkgs/pkgs/build-support/buildenv/default.nix:57:21, called from undefined position:
attribute ‘bin’ missing, at /home/james/nixpkgs/pkgs/build-support/buildenv/default.nix:57:30
```

cc @Fuuzetsu as Hunspell maintainer.
