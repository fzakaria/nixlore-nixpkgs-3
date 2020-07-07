From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: clean up dependencies, build for release, fix tests, fix `--systemd` option, fix `umount.s3ql`
Date: Tue, 07 Jul 2020 22:30:26 +0000
Message-ID: <67541.rc451180345@nixpkgs.nixlore.dev>
In-Reply-To: <67541.patch.44433ab3ac59@nixpkgs.nixlore.dev>
References: <67541@nixpkgs.nixlore.dev> <67541.patch.44433ab3ac59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67541#discussion_r451180345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
> @@ -11,25 +11,45 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    google-auth-oauthlib
> +    google_auth
> +    llfuse
> +    requests
> +    systemd
> +  ] ++ [
> +    psmisc # `umount.s3ql` requires `fuser`
> +    utillinuxMinimal.bin # `umount.s3ql` requires `umount`

This will not put those dependencies on `PATH`. You will need to patch the paths in https://github.com/s3ql/s3ql/blob/02b4b5b0775e3e9fb61581d4ab917aa351802b43/src/s3ql/umount.py.
