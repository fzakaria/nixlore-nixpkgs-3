From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [NixOS] Fix + update `hardware.parallels` config option
Date: Sat, 07 Oct 2017 18:13:52 +0000
Message-ID: <27513.c334955597@nixpkgs.nixlore.dev>
In-Reply-To: <27513@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513#issuecomment-334955597
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Above: prlcc as root has been removed.

[I've rebased this PR onto channels/nixos-17.09 and everything works.](https://github.com/lukeadams/nixpkgs/tree/prl-tools-fix-17.09)

Additionally, diffing the directory structure from v12 (Parallels Tools)/v13(Parallels Tools 1) produces nearly identical output. The only differences are a few install scripts which we don't use!
```
Bitrig:Volumes lukeadams$ diff <( tree "Parallels Tools" ) <( tree "Parallels Tools 1" )
1c1
< Parallels\ Tools
---
> Parallels\ Tools\ 1
7d6
< │   ├── hname.sh
63a63
> │   ├── install-cli.sh
78c78,79
< │   ├── prlfsmountd.sh
---
> │   ├── prltimesync.fc
> │   ├── prltimesync.te
94a96,99
> │   ├── gnome-coherence
> │   │   ├── extension.js
> │   │   ├── metadata.json
> │   │   └── stylesheet.css
99a105
> │   ├── prlfsmountd.sh
131c137
< 30 directories, 98 files
---
> 31 directories, 103 files
```
