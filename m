From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Sat, 29 May 2021 14:55:15 +0000
Message-ID: <86967.rc641947948@nixpkgs.nixlore.dev>
In-Reply-To: <86967.rc641938445@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.rc641938445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r641947948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -55,6 +57,21 @@ let
> [...]
> +        description = ''
> +          List of paths that should be mounted before this one. Note that you do
> +          not need to add the exact value of .device or .mountPoint to this list.
> +
> +          If a path is added to this list, any other filesystem whose mount point is
> +          a parent of the path will be mounted before this filesystem. You can
> +          specify any path here: the paths do not need to actually be the
> +          .mountPoint of some other filesystem.

Updated suggestion:
```suggestion
          List of paths that, in addition to all prefixes of <option>device</option> or <option>mountPoint</option>, should be mounted before this one.
          If a path is added to this list, any other filesystem whose mount point is
          a parent of the path will be mounted before this filesystem.
          The paths do not need to actually be the
          <option>mountPoint</option> of some other filesystem.
```
