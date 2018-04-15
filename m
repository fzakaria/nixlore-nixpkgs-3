From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: uses packages from wrong kernel?
Date: Sun, 15 Apr 2018 12:07:33 +0000
Message-ID: <35157.c381401462@nixpkgs.nixlore.dev>
In-Reply-To: <35157@nixpkgs.nixlore.dev>
References: <35157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35157#issuecomment-381401462
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because bumblebee gets passed `linuxPackages.nvidia_x11` rather than the system kernelPackages. I think an appropriate solution would be to move it to kernelPackages itself, but I'm not sure how to get the 32-bit stuff working with that.

```
bumblebee = callPackage ../tools/X11/bumblebee {
  nvidia_x11 = linuxPackages.nvidia_x11;
  nvidia_x11_i686 = if system == "x86_64-linux"
    then pkgsi686Linux.linuxPackages.nvidia_x11.override { libsOnly = true; }
    else null;
  primusLib_i686 = if system == "x86_64-linux"
    then pkgsi686Linux.primusLib
    else null;
  libglvnd_i686 = if system == "x86_64-linux"
    then pkgsi686Linux.libglvnd
    else null;
};
```
