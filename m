From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automounter fails to mount NFS
Date: Mon, 13 Nov 2017 11:34:26 +0000
Message-ID: <29507.c343893008@nixpkgs.nixlore.dev>
In-Reply-To: <29507@nixpkgs.nixlore.dev>
References: <29507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29507#issuecomment-343893008
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `nfs-utils` in your system packages? If not, can you add it and retry? It looks like `mount` depends on `mount.nfs` being present in one of system-wide locations `/run/wrappers/bin:/var/run/current-system/sw/bin:/sbin`:
https://github.com/NixOS/nixpkgs/blob/c2b9ab578de944f336c905ebc0ea1820472b2f25/pkgs/os-specific/linux/util-linux/default.nix#L49

See https://github.com/NixOS/nixpkgs/blob/c2b9ab578de944f336c905ebc0ea1820472b2f25/pkgs/os-specific/linux/util-linux/default.nix#L40 for comments why it's done this way.

If this is the source of the issue, one options is to make `autofs` NixOS module add relevant mount helper packages to system packages or only check their presence. Not ideal, but should save other people surprises.
