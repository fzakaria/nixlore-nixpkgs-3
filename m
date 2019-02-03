From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: account for mount points & devices with spaces & tabs in the name
Date: Sun, 03 Feb 2019 10:25:31 +0000
Message-ID: <50234.c460039823@nixpkgs.nixlore.dev>
In-Reply-To: <50234@nixpkgs.nixlore.dev>
References: <50234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50234#issuecomment-460039823
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! How do I test this? I mounted a btrfs subvolume with spaces and tabs in the subvolume name and the mount point name. I cloned your fork.

I tried to rebuild my system from it with `NIX_PATH="nixpkgs=$PWD:$NIX_PATH sudo nixos-rebuild switch"`, but I'm not sure if the right `nixos-generate-config` is executed. Either way it doesn't show the subvolume.

I tried to execute the perl script directly, but that gives me

```
Can't locate File/Slurp.pm in @INC (you may need to install the File::Slurp module) (@INC contains: /nix/store/mbwav8kz8b3y471wjsybgzw84mrh4js9-perl-5.28.1/lib/perl5/site_perl/5.28.1/x86_64-linux-thread-multi /nix/store/mbwav8kz8b3y471wjsybgzw84mrh4js9-perl-5.28.1/lib/perl5/site_perl/5.28.1 /nix/store/mbwav8kz8b3y471wjsybgzw84mrh4js9-perl-5.28.1/lib/perl5/5.28.1/x86_64-linux-thread-multi /nix/store/mbwav8kz8b3y471wjsybgzw84mrh4js9-perl-5.28.1/lib/perl5/5.28.1) at nixos/modules/installer/tools/nixos-generate-config.pl line 8.
BEGIN failed--compilation aborted at nixos/modules/installer/tools/nixos-generate-config.pl line 8.
```
