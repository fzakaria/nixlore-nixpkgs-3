From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: clean up dependencies, build for release, fix tests, fix `--systemd` option, fix `umount.s3ql`
Date: Thu, 09 Jul 2020 16:27:52 +0000
Message-ID: <67541.rc452342086@nixpkgs.nixlore.dev>
In-Reply-To: <67541.rc451179291@nixpkgs.nixlore.dev>
References: <67541@nixpkgs.nixlore.dev> <67541.rc451179291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67541#discussion_r452342086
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

`HOME=/build` was a suggestion from sphalerite on NixOS IRC, to fix the `/homeless-shelter` issue: <https://logs.nix.samueldr.com/nixos/2019-08-26#;>. I'm not sure what exactly the suggestion was based on.
