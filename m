From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create bootable config with systemd-boot and ZFS
Date: Fri, 31 Mar 2017 02:46:39 +0000
Message-ID: <24495.c290601029@nixpkgs.nixlore.dev>
In-Reply-To: <24495@nixpkgs.nixlore.dev>
References: <24495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24495#issuecomment-290601029
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the problem is, but [my configuration], which works
as far as I know, doesn't mention `efiSysMountPoint` or the obsolete
`gummiboot`, uses Boolean `false` rather than string `"false"` for
`forceImportAll`/`forceImportRoot`, and has `"vfat"` in both
`supportedFilesystems` options. Making these changes in your
configuration *might* help, though I doubt it will solve your problem.

[my configuration]: <https://github.com/8573/nixos-config/blob/master/sections/boot/default.nix>
