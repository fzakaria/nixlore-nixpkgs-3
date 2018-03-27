From: "csawyerYumaed" <csawyerYumaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Tue, 27 Mar 2018 20:54:26 +0000
Message-ID: <37141.c376671979@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-376671979
X-GitHub-Login: csawyerYumaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For nix morons like me, that get here and don't have tkinter and use nix-darwin:

environment.systemPackages =
[
pkgs.python36Full
pkgs.python36Packages.tkinter
]

worked for me:

```bash
$ /run/current-system/sw/bin/python3
Python 3.6.4 (default, Mar 21 2018, 14:15:32)
[GCC 4.2.1 Compatible Clang 5.0.1 (tags/RELEASE_501/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import tkinter
>>>
```
