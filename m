From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/stage-1, nixos/f2fs: added F2FS resizing
Date: Tue, 19 Jun 2018 11:19:36 +0000
Message-ID: <42183.rc196384233@nixpkgs.nixlore.dev>
In-Reply-To: <42183.patch.4fa88fcecb4c@nixpkgs.nixlore.dev>
References: <42183@nixpkgs.nixlore.dev> <42183.patch.4fa88fcecb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42183#discussion_r196384233
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -128,6 +128,13 @@ let
>          copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
>        ''}

maybe something like:

```
${optionalString (any (fs: fs.autoResize && (lib.hasPrefix "ext" fs.fsType)) fileSystems)
```

but it could be also the case that only ext4 supports resizing, in which case the check can be simplified
