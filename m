From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pdftk on Darwin
Date: Sat, 23 Sep 2017 19:50:31 +0000
Message-ID: <29715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29715
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is just to note down a couple of things that I found:

We are currently shipping GCJ built on GCC 4.9. Updating it to GCC 6.4 makes it build on Darwin.
The only dependency that truly needs GCJ is Pdftk (Rhino can just run on the OpenJDK).

The latest version of Pdftk is 2.0.2, its source has been released in July 2013

Reverse deps of Pdftk are Impressive (presentation tool, latest release in 2015), diffoscope (optional dependecy), mwlib (python software to convert from mediawiki to formats like pdf, latest release in 2014)

GCC dropped support for GCJ in GCC7, and thus (even on Linux) we might eventually drop pdftk in a few years, luckily the only actively developed dependency (diffoscope) seems to have it only as an optional dependency.

I attempted to build Pdftk on Darwin, but it's failing due to it being unable to find ecj1 and gcjh.

The former might be the eclipse compiler (but it's not available when building gcj4.9 on Linux, either) and it's not clear if it's truly included with GCC (I'd be surprised). The latter is a binary that would generate header files. To check if it's missing from GCJ6, we should rebuild it on Linux.

[Here's a page](https://stackoverflow.com/questions/32505951/pdftk-server-on-os-x-10-11) with discussion on difficulties (and workarounds and alternatives) with the installation of pdtk on Macos

To get it working on [Homebrew others are relying on](https://github.com/turforlag/homebrew-cervezas/blob/master/pdftk.rb) the prebuilt binary downloaded directly from upstream.

### Steps to reproduce

Once bumped version of gcj

    nix-build -A pdftk

## Technical details

* System: Macos 10.12.6
* Nix version: 1.11.14
* Nixpkgs version: f7d7c7bedfa54b97420

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29715
