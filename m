From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 12.0.90041 -> 13.1.3026
Date: Sat, 14 Jul 2018 13:34:13 +0000
Message-ID: <39579.c405024128@nixpkgs.nixlore.dev>
In-Reply-To: <39579@nixpkgs.nixlore.dev>
References: <39579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39579#issuecomment-405024128
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get Segmentation Fault.
```
$ nix run -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9badee01c1540629f6841177d0067682fbc7f437.tar.gz nixpkgs.teamviewer -c teamviewer
Init...
CheckCPU: SSE2 support: yes
Checking setup...
Launching TeamViewer ...
Launching TeamViewer GUI ...
Segmentation fault

$ teamviewer --version

 TeamViewer                           13.1.3026  (DEB)

```
Previous version at least launches
```
$ nix run -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/6e55d835762cef7015ee703e6d5edb1f188467.tar.gz nixpkgs.teamviewer -c teamviewer
```
