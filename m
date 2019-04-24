From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asyncssh: 1.15.1 -> 1.16.1
Date: Wed, 24 Apr 2019 08:45:45 +0000
Message-ID: <60096.rc278016617@nixpkgs.nixlore.dev>
In-Reply-To: <60096.patch.a39bb0fd9953@nixpkgs.nixlore.dev>
References: <60096@nixpkgs.nixlore.dev> <60096.patch.a39bb0fd9953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60096#discussion_r278016617
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
> @@ -1,18 +1,35 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "f2065a8b3af0c514c8de264e7b01f08df5213b707bacb7e7c080bd46c3e3bc35";
> +    sha256 = "0qia1ay2dhwps5sfh0hif7mrv7yxvykxs9l7cmfp4m6hmqnn3r5r";
>    };
>  
> +  patches = [
> +    # Reverts https://github.com/ronf/asyncssh/commit/4b3dec994b3aa821dba4db507030b569c3a32730

Why not use `fetchpatch` with `revert = true`?
