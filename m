From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Fri, 03 Jul 2020 02:43:05 +0000
Message-ID: <85895.rc449349168@nixpkgs.nixlore.dev>
In-Reply-To: <85895.rc440253421@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.rc440253421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r449349168
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -236,6 +237,30 @@ in
>          '';
>        };
>  
> +      extraGrubInstallArgs = mkOption {
> +        default = [ ];
> +        example = [ "--modules=nativedisk ahci pata part_gpt part_msdos diskfilter mdraid1x lvm ext2" ];

> whether separate arguments go in separate string entries, or if it's allowable to have several options together

Separate `grub-install` arugments go into separate string entries. [Example for passing modules this way.](
https://lists.gnu.org/archive/html/help-grub/2012-03/msg00085.html).

The perl script uses [`system PROGRAM LIST`](https://perldoc.perl.org/functions/system.html) to spawn `grub-install`, which explains

> If there is more than one argument in LIST, or if LIST is an array with more than one value, starts the program given by the first element of the list with arguments given by the rest of the list. If there is only one scalar argument, the argument is checked for shell metacharacters, ...

We pass a `LIST` to it, so the individual elements go straight to `execve()`.

I will add this to `description`:
```
The list elements are passed directly as <literal>argv</literal>
arguments to the <literal>grub-install</literal> program, in order.
````

---

Just for extra clarity for anyone reading, this means that

> `extraGrubInstallArgs = [ "--modules=nativedisk" ahciStr "pata part_gpt part_msdos diskfilter mdraid1x lvm ext2" ]`

from your example is illegal, because grub expects `--modules=space separated list of modules` to be a single argv argument.
