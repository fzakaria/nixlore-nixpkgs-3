From: "yamad" <yamad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R on darwin does not build usable graphics devices
Date: Sat, 25 Feb 2017 01:21:53 +0000
Message-ID: <23165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23165
X-GitHub-Login: yamad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The graphics capabilities of R are hobbled in the Darwin build. On my machine, only the PDF device works at all. Interactive print-to-screen devices (x11, quartz) are not available. Some save-to-file devices (png, jpeg) are broken and result in segfaults and a "memory not mapped" error.

One clue may be that the build skips cairo support, because the configure step complains that cairo is not built with xlib support.

I tried working on this a little myself and would like to figure it out, but I don't understand enough about how darwin GUIs are supposed to work on nix, if at all. @copumpkin 

For reference, here is the relevant R manual section for how they build for macOS: https://cran.r-project.org/doc/manuals/r-release/R-admin.html#macOS

### Steps to reproduce

1) Install R or rWrapper
2) Open R console
3) Enter: `plot(c(1,1))`
4) A plot should pop up in a new window, but nothing happens here.

3b) Other errors:

```r
> png()        # or jpeg(), selects a graphics device
> plot(c(1,1)) # plot a simple point 

*** caught segfault ***
address 0xa00000003f, cause 'memory not mapped' 
```

```r
> x11()
Error in .External2(C_X11, d$display, d$width, d$height, d$pointsize,  :
  unable to start device X11cairo
In addition: Warning message:
In x11() : unable to open connection to X11 display ''
```

```r
> quartz()
Warning message:
In quartz() : Quartz device is not available on this platform
```


## Technical details

* System: Darwin, macOS 10.11.6
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre101652.b87be6e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23165
