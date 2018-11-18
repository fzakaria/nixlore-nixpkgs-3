From: "gallexme" <gallexme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to run 64 bit programs with wine?
Date: Sun, 18 Nov 2018 22:34:05 +0000
Message-ID: <50615.c439732094@nixpkgs.nixlore.dev>
In-Reply-To: <50615@nixpkgs.nixlore.dev>
References: <50615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50615#issuecomment-439732094
X-GitHub-Login: gallexme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got it to work with:
```nix
let wine = pkgs.wine.override { wineBuild = "wine64"; };
```
above my service, but shouldnt the wine pkg include 64bit as default?

next problem tho:
my win application now throws Exception code: E06D7363  at 7B450957
Fault address:  7B450957 01:0002F957 C:\windows\system32\KERNEL32.dll

same application works inside docker tho with the  https://dl.winehq.org/wine-builds/ubuntu/   winehq-stable apt package

gotta probably have to dig deeper to find the issue :/
