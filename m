From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Mon, 29 Oct 2018 18:39:19 +0000
Message-ID: <49403.c434030747@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-434030747
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have some intermediate path that we can go without pulling in all those dependencies for all the tests?

I'm not sure there is. Maybe it's better to have two variants `qemu_test_minimal` (the minimum needed to run the automated tests on Hydra) and `qemu_test` (for `nixos-build-vms` and developing/building nixos tests. But that would require some refactoring.
