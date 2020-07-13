From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: clean up dependencies, build for release, fix tests, fix `--systemd` option, fix `umount.s3ql`
Date: Mon, 13 Jul 2020 14:53:20 +0000
Message-ID: <67541.rc453708899@nixpkgs.nixlore.dev>
In-Reply-To: <67541.rc451179291@nixpkgs.nixlore.dev>
References: <67541@nixpkgs.nixlore.dev> <67541.rc451179291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67541#discussion_r453708899
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
> @@ -11,25 +11,45 @@ python3Packages.buildPythonApplication rec {
> [...]
>      ${python3Packages.python.interpreter} ./setup.py build_cython build_ext --inplace
>    '';
>  
>    checkPhase = ''
> -    # Removing integration tests
> -    rm tests/t{4,5,6}_*
> -    pytest tests
> +    HOME=/build pytest tests

Done. Ironically `$TMPDIR` was `/build` when I tested it.
