From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount dependence (setuid?) for sshfs-fuse
Date: Fri, 30 Aug 2013 12:16:36 +0000
Message-ID: <458.c23557165@nixpkgs.nixlore.dev>
In-Reply-To: <458@nixpkgs.nixlore.dev>
References: <458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458#issuecomment-23557165
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sshfs myremotecomputer:/tmp mydir

fusermount: cannot run `/nix/var/nix/profiles/default/bin/fusermount': No such file or directory  

but i've also seen: 
                     https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/fuse/builder.sh

this error was caused since i was installing using:
  nix-env -i fuse sshfsFuse

but instead one must install like this:
   environment.systemPackages = [fuse sshfsFuse ], and load fuse module
