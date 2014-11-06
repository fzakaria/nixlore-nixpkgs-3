From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [WIP] Improve printing experience and update related packages
Date: Thu, 06 Nov 2014 13:43:11 +0000
Message-ID: <4857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4857
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my effort to improve printing for me and update packages while I'm at it. It consists of:
- updating cups to 2.0
- adding patch that allows to use multifunctional devices with it (fixing access rights)
- updating ghostscript and dropping GNU fork (looks like its development has been discontinued)
- adding cups-filters and other required infrastructure for the new cups
- (not yet looked at) making cups show all available printer drivers when adding new printer.

It's related to #4680 and #4711 .

I wanted to ask for a Hydra jobset, since my home server seems to be too weak for rebuilding everything dependent on cups and stuff (building for half a day and it's stuck on one of chromiums for 4hrs already, with chromiumDev yet on its way).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4857
base-commit: 3d8e94bc8e5c6c4b564f9e8f4cb7986e447a2288
