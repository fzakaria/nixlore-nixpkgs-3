From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.faulthandler: 3.1 -> 3.2 and fix build; python2Packages.pytest-faulthandler: remove
Date: Fri, 27 Mar 2020 05:13:53 +0000
Message-ID: <83466.rc399039543@nixpkgs.nixlore.dev>
In-Reply-To: <83466.patch.215e55b488c3@nixpkgs.nixlore.dev>
References: <83466@nixpkgs.nixlore.dev> <83466.patch.215e55b488c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83466#discussion_r399039543
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faulthandler/disable-env-test.patch b/pkgs/development/python-modules/faulthandler/disable-env-test.patch
> @@ -0,0 +1,13 @@
> [...]
> ++++ b/tests.py
> +@@ -394,7 +394,7 @@ class FaultHandlerTests(unittest.TestCase):
> +             print(faulthandler.is_enabled())
> +             """,
> +             env=dict(os.environ, PYTHONFAULTHANDLER='x'))
> +-        self.assertEqual(output, ["True"])
> ++        #self.assertEqual(output, ["True"])
> +         self.assertEqual(exitcode, 0)

pytest should be able to run unittest test suites, and it allows for you to easily filter a few tests, but pathcing also works.
