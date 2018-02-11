From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: ignore timeout in tests
Date: Sun, 11 Feb 2018 21:45:48 +0000
Message-ID: <34858.rc167451039@nixpkgs.nixlore.dev>
In-Reply-To: <34858.rc167450722@nixpkgs.nixlore.dev>
References: <34858@nixpkgs.nixlore.dev> <34858.rc167450722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34858#discussion_r167451039
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/pynacl-no-timeout-and-deadline.patch b/pkgs/development/python-modules/pynacl/pynacl-no-timeout-and-deadline.patch
> @@ -0,0 +1,49 @@
> [...]
> + 
> + import pytest
> +@@ -411,7 +411,7 @@ def test_str_verify_argon2_ref_fail(password_hash, password):
> +        integers(min_value=1024 * 1024,
> +                 max_value=16 * 1024 * 1024)
> +        )
> +-@settings(deadline=1500, max_examples=20)
> ++@settings(timeout=unlimited, deadline=None, max_examples=20)

Because it's set to 60s by default: http://hypothesis.readthedocs.io/en/latest/settings.html?highlight=timeout#hypothesis.settings.timeout

I put a time.sleep into the tests and not specifying the timeout actually lets it fail if it takes longer than 60s. Of course you need a really really slow system for this to take longer than a minute.
