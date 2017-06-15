From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R on darwin does not build usable graphics devices
Date: Thu, 15 Jun 2017 11:57:14 +0000
Message-ID: <23165.c308709533@nixpkgs.nixlore.dev>
In-Reply-To: <23165@nixpkgs.nixlore.dev>
References: <23165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23165#issuecomment-308709533
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I get an odd error message, the plotting capabilities seem to work fine:
```
> plot(c(1,1))
xcrun: error: active developer path ("/Library/Developer/CommandLineTools") does not exist, use `xcode-select --switch path/to/Xcode.app` to specify the Xcode that you wish to use for command line developer tools (or see `man xcode-select`)
Warning message:
running command ''otool' -L '/nix/store/76vywy5qc0y55ahyxpm7yzlr9pr97m70-R-3.4.0/lib/R/modules/R_X11.so'' had status 1 
```
OS 10.11.6, 
nix-env (Nix) 1.11.9,
"17.09pre108299.ec9a23332f"


`x11()` opens a window, while `quartz()` also only yields: `In quartz() : Quartz device is not available on this platform`
