From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfree should be more granular
Date: Sun, 05 Oct 2014 17:32:30 +0000
Message-ID: <2188.c57945216@nixpkgs.nixlore.dev>
In-Reply-To: <2188@nixpkgs.nixlore.dev>
References: <2188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2188#issuecomment-57945216
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question is where this should be documented.

Initially I added a comment in the source:
```
  # Alow granular checks to allow only some unfree packages
  # Example:
  # {pkgs, ...}:
  # {
  #   allowUnfree = false;
  #   allowUnfreePredicate = (x: pkgs.lib.hasPrefix "flashplayer-" x.name);
  # }
```
It could also be said that it gets the same arguments as mkDerivation does. Unfortunately, current NixPkgs license check design doesn't allow you a simple way to compare the package under consideration with a package specified by attribute name. To get close to this functionality you have to use

`(import <nixpkgs> {config={allowUnfree=true;};})`

For example,
```
  allowUnfreePredicate = (x: (x.name == 
    (import <nixpkgs> 
      {config={allowUnfree=true;};}
      ).linuxPackages_3_16.nvidia_x11.name));
```
Unfortunately, you cannot compare outPath because mkDerivation refuses to even instantiate unfree packages. This approach is more pure in the sense of not tainting user's system with any parts of unrequested unfree packages, but adds one more place where name collision for packages can be problematic.

So what and where would you like to put?

Maybe you could ask some questions and then open a pull request with
what would help you use it if it were initially available.
