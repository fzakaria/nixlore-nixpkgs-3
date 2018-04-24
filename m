From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (really) Package ibtool
Date: Tue, 24 Apr 2018 20:03:31 +0000
Message-ID: <39433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39433
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apple has two formats for UI layouts: .xib and .nib. ```.nib``` is the old style binary layout that can be used natively by Cocoa/Carbon. ```.xib``` is an XML file that is designed to be checked into Git repositories and can be compiled into ```.nib```. Lots of repos will just provide the ```.xib``` file and compile it as a build step using ```ibtool```. Unfortunately for us, Apple has never released the source for ```ibtool``` which means that we cannot package most UI apps. A while back I worked to get Microsoft's xib2nib tool to work only to discover later that it only works with CocoaTouch interfaces. Three possible solutions are available to us:

- Work with WinObjC to add Cocoa support to xib2nib.
- Provide an "impure" ibtool scraped from Apple's XCode.
- Kindly ask package maintainers to ship tarballs with the .nib file included.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39433
