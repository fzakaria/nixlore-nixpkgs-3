From: "James-E-A" <James-E-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: palemoon: enable devltools by default?
Date: Tue, 26 Dec 2017 17:26:13 +0000
Message-ID: <33078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33078
X-GitHub-Login: James-E-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description + Steps to reproduce

When installing Pale Moon via `nix-env -i palemoon`, the Element Inspector, Network Monitor, and all the rest are missing.

## Technical details

According to https://developer.palemoon.org/Developer_Guide:Build_Instructions/Pale_Moon/Linux,

> Make sure [`.mozconfig`] contains at least the following for a build that is similar to official builds:
>````
>[…]
>ac_add_options --enable-devtools
>[…]
>````

While I'm sure that, given enough knowledge of Nix, this could be overridden by the end-user, it should be configured by default like the official builds..such an important piece of the browser should not be left out by default, especially when it's part of the official build configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33078
