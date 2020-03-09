From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_borgbackup:_1.1.10_=E2=86=92_1.1.11?=
Date: Mon, 09 Mar 2020 00:17:29 +0000
Message-ID: <82052.rc389422090@nixpkgs.nixlore.dev>
In-Reply-To: <82052.rc389417978@nixpkgs.nixlore.dev>
References: <82052@nixpkgs.nixlore.dev> <82052.rc389417978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82052#discussion_r389422090
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
> @@ -58,7 +58,7 @@ python3.pkgs.buildPythonApplication rec {
>      HOME=$(mktemp -d) py.test --pyargs borg.testsuite
>    '';
>  
> -  # 63 failures, needs pytest-benchmark
> +  # 64 failures, needs pytest-benchmark

This look like the test suite simply tries to use the current working directory (which is read-only), instead of setting up a temporary scratchdir.

You could try a `cd $(mktemp -d)` before invoking the tests, and if that works, ask upstream to use https://pytest.readthedocs.io/en/2.7.3/tmpdir.html instead of just assuming the folder is write-able.
