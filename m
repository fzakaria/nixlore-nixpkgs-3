From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] androidenv: update generated expressions
Date: Tue, 10 Mar 2020 10:01:16 +0000
Message-ID: <82118.c597001313@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118#issuecomment-597001313
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucafavatella To make my life a bit easier when it comes to reviewing. Can you try to run the tests in this repository? https://github.com/svanderburg/nix-androidenvtests

You can find tests in this folder: https://github.com/svanderburg/nix-androidenvtests/tree/master/tests

If you take a look at the root expression in `deployment/default.nix`, then you'll might notice that there is a parameter called `useUpstream` that is set to `false`. If you change this parameter to `true` then it will try to build the testcases with the `androidenv` implementation that is in Nixpkgs, instead of the implementation in the repository.

For example, running the following testcase described in the README.md file with the `useUpstream` parameter:

```bash
nix-build -A emulate_myfirstapp_debug.host_x86_64-linux.build_16.emulate_16.armeabi-v7a --arg useUpstream true
```

will build a script that builds an APK and launches the emulator using the `androidenv` from Nixpkgs.

If these testcases succeed, then there is nothing holding me back from integrating these changes into Nixpkgs.
