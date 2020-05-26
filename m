From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: extend python test with site-packages import
Date: Tue, 26 May 2020 19:37:32 +0000
Message-ID: <88787.rc430660172@nixpkgs.nixlore.dev>
In-Reply-To: <88787.rc429651145@nixpkgs.nixlore.dev>
References: <88787@nixpkgs.nixlore.dev> <88787.rc429651145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88787#discussion_r430660172
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests/test_python.py b/pkgs/development/interpreters/python/tests/test_python.py
> @@ -46,6 +46,12 @@ def test_base_prefix(self):
>      def test_python_version(self):
>          self.assertTrue(platform.python_version().startswith(PYTHON_VERSION))
>  
> +    @unittest.skipIf(IS_NIXENV and IS_VENV, "TODO: Import from site-package does not work in nixenv-venv.")

I'm running the tests against staging right now, and have a PR waiting against staging. I changed the wording in skipIf to be "Unsupported: ..."
