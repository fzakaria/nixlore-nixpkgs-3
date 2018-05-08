From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 2.4.15 -> 3.1-1
Date: Tue, 08 May 2018 14:33:14 +0000
Message-ID: <39616.c387423257@nixpkgs.nixlore.dev>
In-Reply-To: <39616@nixpkgs.nixlore.dev>
References: <39616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-387423257
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing a problem because the proper GNUCash upgrade procedure is to open the data files in each major version:

> Can a new GnuCash release still read my old data file?
> 
>     A: The answer depends on how much forward you want to go. See Development_Process#Release_Version_Numbering for an explanation of the GnuCash Release Version Numbering system...
> 
>     Major releases 
>         The data format between major release can change. However, the GnuCash developers try very hard to be as compatible as possible. Each major series is normally at least compatible with the previous major series. So if you have a data file created with GnuCash 2.0.3, you should be able to open this with for example 2.2.5. Skipping a major release may cause issues though.
> 
>         You can skip major releases by doing the conversion in two steps. Suppose you want to jump from version 1.8.12 to 2.2.9. To do so, you should first open the file with a GnuCash 2.0.x release, save it from within 2.0.x and then open the saved file in 2.2.9. See https://wiki.gnucash.org/wiki/FAQ#Using_Different_Versions.2C_Up_And_Downgrade

This change causes a skip in major releases: 2.4 -> 3.1. I understand skipping 2.6 since reporting didn't work, but now that webkitgtk-2.4 doesn't build the upgrade process is broken. For example, in my case, I no longer have access to the accounts hierarchy/tree when I open 2.4 files with 3.1.
```

checking for XDAMAGE... no
configure: error: Package requirements (xdamage) were not met:

No package 'xdamage' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables XDAMAGE_CFLAGS
and XDAMAGE_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
builder for '/nix/store/5imz7h7n315hc0xv41rhd096hcwmgfm3-webkitgtk-2.4.11.drv' failed with exit code 1
cannot build derivation '/nix/store/683gkwijs7nmzv5k7xsiziqgvnffjvax-gnucash-2.6.18-1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/683gkwijs7nmzv5k7xsiziqgvnffjvax-gnucash-2.6.18-1.drv' failed
```
