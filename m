From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Sun, 20 May 2018 15:49:03 +0000
Message-ID: <40771.rc189462851@nixpkgs.nixlore.dev>
In-Reply-To: <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev> <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#discussion_r189462851
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/star/default.nix b/pkgs/tools/archivers/star/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "Star is a very fast tar like tape archiver with  improved functionality.";
> +    longDescription = ''
> +Star archives and extracts multiple files to and from a single file called a tarfile.
> +A tarfile is usually a magnetic tape, but it can be any file.
> +In all cases, appearance of a directory name refers to the files and (recursively) sub-directories of that directory.
> +Star's actions are controlled by the mandatory command flags from the list below.
> +The way star acts may be modified by additional options.
> +Note that unpacking tar archives may be a security risk because star may overwrite existing files.

These lines should all be indented:

```
    longDescription = ''
      Star archives and extracts multiple files to and from a single file called a tarfile.
      …
      Note that unpacking tar archives may be a security risk because star may overwrite existing files.
    '';
```
