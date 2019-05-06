From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: add writeShellScript and minor cleaning
Date: Mon, 06 May 2019 18:46:47 +0000
Message-ID: <61052.rc281309938@nixpkgs.nixlore.dev>
In-Reply-To: <61052.patch.103ab24e947b@nixpkgs.nixlore.dev>
References: <61052@nixpkgs.nixlore.dev> <61052.patch.103ab24e947b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61052#discussion_r281309938
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -132,12 +134,38 @@ rec {
> [...]
> +   * # Writes my-file to /nix/store/<store path>/my-file and makes executable.
> +   * writeShellScript "my-file"
> +   *   ''
> +   *   Contents of File
> +   *   '';
> +   *
> +  */
> +  writeShellScript = name : text :

```suggestion
  writeShellScript = name: text:
```

For consistency
