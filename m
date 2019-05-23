From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowfox: 1.7.20 -> 2.0.1
Date: Thu, 23 May 2019 01:40:10 +0000
Message-ID: <61924.c495035083@nixpkgs.nixlore.dev>
In-Reply-To: <61924@nixpkgs.nixlore.dev>
References: <61924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61924#issuecomment-495035083
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on my machine:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/dtzWill/nixpkgs/archive/update/shadowfox-2.0.1.tar.gz"; }) {}; pkgs.shadowfox)'
```
`shadowfox-updater` seems to run:
```
$ ./result/bin/shadowfox-updater --help
Usage of ./result/bin/shadowfox-updater:
  -generate-uuids
    	Wheter to automatically generate UUIDs or not
  -profile-index int
    	Index of profile to use
  -profile-name string
    	Name of profile to use, if not defined or not found will fallback to profile-index
  -set-dark-theme
    	Wheter to automatically set Firefox's dark theme
  -uninstall
    	Wheter to install or uninstall ShadowFox
```
`compiler` doesn't work, should it?
```
$ ./result/bin/compiler --help
panic: exec: "go": executable file not found in $PATH

goroutine 1 [running]:
main.checkErr(...)
	/build/source/compiler/main.go:10
main.main()
	/build/source/compiler/main.go:36 +0x4cf
```
