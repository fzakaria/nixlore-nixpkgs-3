From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_borgbackup:_1.1.10_=E2=86=92_1.1.11?=
Date: Sun, 08 Mar 2020 23:27:54 +0000
Message-ID: <82052.rc389417978@nixpkgs.nixlore.dev>
In-Reply-To: <82052.patch.dbff9b547955@nixpkgs.nixlore.dev>
References: <82052@nixpkgs.nixlore.dev> <82052.patch.dbff9b547955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82052#discussion_r389417978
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

We have `pytest-benchmark` since eb6e376753619cb1fcb57e3ef2075e836ec9dd3e (and it got bumped in the meantime as well). Can you take a look if we can run some of the tests?
