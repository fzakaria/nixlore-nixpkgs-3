From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: ignore timeout in tests
Date: Sun, 11 Feb 2018 21:36:19 +0000
Message-ID: <34858.rc167450722@nixpkgs.nixlore.dev>
In-Reply-To: <34858.patch.cb00c506035e@nixpkgs.nixlore.dev>
References: <34858@nixpkgs.nixlore.dev> <34858.patch.cb00c506035e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34858#discussion_r167450722
X-GitHub-Login: dotlambda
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

When there was no timeout before, why do you have to set it to unlimited?
