From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: hydra: enable darwin build on 2017-11-21
Date: Thu, 18 Jan 2018 11:48:01 +0000
Message-ID: <33985.c358623593@nixpkgs.nixlore.dev>
In-Reply-To: <33985@nixpkgs.nixlore.dev>
References: <33985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33985#issuecomment-358623593
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update. Currently hydra check phase fails, due to following test cases:
```
not ok 4 - Build 'succeed_with_failed' from jobs/basic.nix should have buildstatus 6 but has 1
not ok 8 - Build 'empty_dir' from jobs/basic.nix should have buildstatus 0 but has 1
not ok 12 - Build 'build1' from jobs/basic.nix should have buildstatus 0 but has 1
not ok 14 - Evaluating jobs/build-output-as-input.nix for second time after building build1 should result in 1 build in queue
not ok 70 - Build 'with_spaces' from jobs/build-products.nix should have buildstatus 0 but has 1
```
which translates to `hydra-queue-runner` runs into `1 = regular Nix failure (derivation returned non-zero exit code)` issues on macOS.
