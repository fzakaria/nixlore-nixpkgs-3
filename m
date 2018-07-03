From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 1.1.1 -> 1.2.0, fix build
Date: Tue, 03 Jul 2018 07:13:13 +0000
Message-ID: <42899.c402036488@nixpkgs.nixlore.dev>
In-Reply-To: <42899@nixpkgs.nixlore.dev>
References: <42899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42899#issuecomment-402036488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42899&attempt_id=682fa90a-9e92-4355-8511-57b299f1485c)

Attempted: buildbot, buildbot-worker, buildbot-pkg, buildbot-ui, buildbot-full

Partial log (click to expand)
```
running=OS_STDOUT_CAPTURE=${OS_STDOUT_CAPTURE:-1} \
OS_STDERR_CAPTURE=${OS_STDERR_CAPTURE:-1} \
OS_TEST_TIMEOUT=${OS_TEST_TIMEOUT:-60} \
${PYTHON:-python} -m subunit.run discover -t ./ .  --load-list /build/tmp7xbbRB
Ran 165 tests in 161.371s
PASSED (id=0)
cannot build derivation '/nix/store/2qj1q97pglaafynkshnmhsxw453d81a7-buildbot-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbrcf5hwhissc7lvcqmn0nlyjy228f68-wrapped-buildbot-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x2c05gk3qickrclcc5iqc8ys70in3hkr-wrapped-buildbot-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2qj1q97pglaafynkshnmhsxw453d81a7-buildbot-1.2.0.drv', '/nix/store/bbrcf5hwhissc7lvcqmn0nlyjy228f68-wrapped-buildbot-1.2.0.drv', '/nix/store/cwgabggday3afy04mwmm9zxl5ggcvc21-buildbot-worker-1.2.0.drv', '/nix/store/x2c05gk3qickrclcc5iqc8ys70in3hkr-wrapped-buildbot-1.2.0.drv' failed
```
