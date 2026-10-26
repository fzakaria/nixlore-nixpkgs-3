From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Mon, 26 Oct 2026 22:44:17 +0000
Message-ID: <525430.rc4383316322@nixpkgs.nixlore.dev>
In-Reply-To: <525430.rc4380369592@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.rc4380369592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r4383316322
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026224417.qdS1reFQEYosH3UdJLFt7GxCfCZVq-YXY5j0_mS9k8E@z>

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -485,12 +485,83 @@ in
> [...]
> +            };
> +            test-khanaa-disabledTests = test-khanaa.overrideAttrs {
> +              pname = "test-unittestCheckHook-disabledTests";
> +              disabledTests = [
> +                "test_general"
> +                "test_setting_form"
> +              ];
> +            };

That's alarming. Thank you for the detailed test results.

We should have our own test samples as well.
Thank you for providing a way to write them.

In addition, i discovered from the [Python `unittest` documentation](https://docs.python.org/3/library/unittest.html) that `python3 -m unittest` takes `-k` whether the `dicover` sub-command is present or not.

> while referencing the test method name only dont do anything!

Going through Python `unittest` documentation again,  I found that the patterns accepted by [`-k`](https://docs.python.org/3/library/unittest.html#cmdoption-unittest-k) flags are only for qualifier matching.

Do you think we should rename the attributes, or simply document `enabledTests` and `disabledTests` correctly?

Update:

Going through the documentation yet again, it does promise that

- For example, `-k foo` matches `foo_tests.SomeTest.test_something`, `bar_tests.SomeTest.test_foo`, but not `bar_tests.FooTest.test_something`

which contradicts your experience.
