From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Tue, 02 Feb 2021 15:27:54 +0000
Message-ID: <86967.rc568693458@nixpkgs.nixlore.dev>
In-Reply-To: <86967.rc568616426@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.rc568616426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r568693458
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -56,6 +56,16 @@ let
> [...]
> +      depends = mkOption {
> +        default = [ ];
> +        example = [ "/persist" ];
> +        type = types.listOf nonEmptyStr;
> +        description = ''
> +          List of paths that must be mounted before this one. Note that you do
> +          not need to add the value of .device or .mountPoint to this list.
> +        '';

I wrote it this way so that you can specify the paths you depend on rather than the mount points, which I believe is occasionally what you actually want. With this, you can write something like the following:
```nix
{
  fileSystems."/nix/.rw-store/work".device = "...";
}
```
and have it work without modifying `fileSystems."/nix/store"`. Granted, it's a contrived example, but I still believe it's better to do it this way.

Perhaps the description could be elaborated to make it clearer what the option does?
```
List of paths that should be mounted before this one. Note that you do
not need to add the value of .device or .mountPoint to this list.

If a path is added to this list, any other filesystem whose mount point is
a parent of the path will be mounted before this filesystem.
```
