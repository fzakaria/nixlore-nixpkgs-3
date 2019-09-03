From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't use single quotes with placeholder
Date: Tue, 03 Sep 2019 16:43:21 +0000
Message-ID: <68016.rc320371447@nixpkgs.nixlore.dev>
In-Reply-To: <68016.patch.59e68d3b742a@nixpkgs.nixlore.dev>
References: <68016@nixpkgs.nixlore.dev> <68016.patch.59e68d3b742a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68016#discussion_r320371447
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix b/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix
> @@ -21,9 +21,9 @@ stdenv.mkDerivation rec {
> [...]
>  
>    makeFlags = [
> -    "PREFIX=${placeholder ''out''}"
> -    "INSTALL_LIB=${placeholder ''out''}/bin"
> -    "INSTALL_MAN=${placeholder ''out''}/share/man/man1"
> +    "PREFIX=${placeholder "out"}"
> +    "INSTALL_LIB=${placeholder "out"}/bin"
> +    "INSTALL_MAN=${placeholder "out""}/share/man/man1"

```suggestion
    "INSTALL_MAN=${placeholder "out"}/share/man/man1"
```
