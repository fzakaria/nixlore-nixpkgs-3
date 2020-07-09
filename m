From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: clean up dependencies, build for release, fix tests, fix `--systemd` option, fix `umount.s3ql`
Date: Thu, 09 Jul 2020 16:50:50 +0000
Message-ID: <67541.rc452355925@nixpkgs.nixlore.dev>
In-Reply-To: <67541.rc451180345@nixpkgs.nixlore.dev>
References: <67541@nixpkgs.nixlore.dev> <67541.rc451180345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67541#discussion_r452355925
X-GitHub-Login: justinlovinger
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

Looking at my logs from the time I made this patch, `umount.s3ql` gave errors like `FileNotFoundError: [Errno 2] No such file or directory: 'fuser': 'fuser'`. Adding those packages to `buildInputs` did not fix the errors, but adding them to `propagatedBuildInputs` did. Someone who understands the role of `propagatedBuildInputs` better than myself may have better insight.
