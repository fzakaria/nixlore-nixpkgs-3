From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.09] libvpx: add patches for CVE-2019-9232, CVE-2019-9325, CVE-2019-9371, CVE-2019-9433
Date: Sat, 30 Nov 2019 21:34:55 +0000
Message-ID: <74751.c560023096@nixpkgs.nixlore.dev>
In-Reply-To: <74751@nixpkgs.nixlore.dev>
References: <74751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74751#issuecomment-560023096
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, I'll just add a note on how I'm running the libvpx `unit-tests` as it's kinda non-standard. Once enabling `unitTestsSupport`, it's then just a matter of using `nix-shell . -A libvpx` and stepping through the phases manually. After `buildPhase`, I just run `LIBVPX_TEST_DATA_PATH=some_dir make test`, `some_dir` being any writeable dir that the test runner will first download a number of test files to before running the tests themselves. Now is a good time to go and do your laundry.
