From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Tue, 03 Sep 2019 09:05:03 +0000
Message-ID: <66723.c527372383@nixpkgs.nixlore.dev>
In-Reply-To: <66723@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#issuecomment-527372383
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch also

> ```
> ERROR: /private/tmp/nix-build-bazel-test-builtin-rules.drv-0/wd/python/BUILD.bazel:6:1: Target '//python:bin' depends on toolchain '@local_config_cc//:cc-compiler-darwin', which cannot be found: error loading package '@local_config_cc//': Unable to find package for @rules_cc//cc:defs.bzl: The repository '@rules_cc' could not be resolved.'
> ERROR: Analysis of target '//python:bin' failed; build aborted: error loading package '@local_config_cc//': Unable to find package for @rules_cc//cc:defs.bzl: The repository '@rules_cc' could not be resolved.
> INFO: Elapsed time: 9.871s
> INFO: 0 processes.
> FAILED: Build did NOT complete successfully (12 packages loaded, 27 targets configured)
> ERROR: Build failed. Not running target
> ```

That's strange, this PR doesn't touch `@local_config_cc` or `@rules_cc`. Do we know that this did not already happen before this PR?
