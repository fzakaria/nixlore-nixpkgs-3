From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: clean up dependencies, build for release, fix tests, fix `--systemd` option, fix `umount.s3ql`
Date: Sun, 29 Nov 2020 02:55:52 +0000
Message-ID: <67541.rc532135645@nixpkgs.nixlore.dev>
In-Reply-To: <67541.patch.44433ab3ac59@nixpkgs.nixlore.dev>
References: <67541@nixpkgs.nixlore.dev> <67541.patch.44433ab3ac59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67541#discussion_r532135645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
> @@ -11,25 +11,45 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  buildInputs = [
> +    sqlite
> +  ];
> +  checkInputs = with python3Packages; [
> +    pytest
> +  ] ++ [
> +    which
> +  ];

```suggestion
  nativeBuildInputs = [ python3Packages.cython ];

  buildInputs = [ sqlite ];

  checkInputs = [ python3Packages.pytest which ];
```
