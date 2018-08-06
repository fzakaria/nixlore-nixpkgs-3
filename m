From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: Identifies the snippet that failed
Date: Mon, 06 Aug 2018 21:18:29 +0000
Message-ID: <44526.c410856123@nixpkgs.nixlore.dev>
In-Reply-To: <44526@nixpkgs.nixlore.dev>
References: <44526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44526#issuecomment-410856123
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr In Home Manager the "chatty" version is the default and there isn't really a non-chatty option. My idea would be to have the default be non-chatty (i.e. only print the failing block) and have the chatty one when using the `-v` option.

So, currently I get the output
```
Starting home manager activation
Activating checkFilesChanged
Activating checkLinkTargets
Activating writeBoundary
Activating uninstallHomeManager
Activating installPackages
replacing old 'home-manager-path'
installing 'home-manager-path'
Activating createHomeInfoDir
Activating createMaildir
Activating gnomeTerminal
Activating linkGeneration
Cleaning up orphan links from /home/rycee
No change so reusing latest profile generation 1306
Creating home file links in /home/rycee
Activating onFilesChange
Activating reloadSystemD
Starting: random-background.service setxkbmap.service
Activating useGtkThemeInQt4
```
by default but would instead get
```
Starting home manager activation
replacing old 'home-manager-path'
installing 'home-manager-path'
Cleaning up orphan links from /home/rycee
No change so reusing latest profile generation 1306
Creating home file links in /home/rycee
Starting: random-background.service setxkbmap.service
```
