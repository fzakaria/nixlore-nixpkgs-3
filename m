From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5ct: 0.24 -> 0.30
Date: Fri, 24 Mar 2017 14:29:11 +0000
Message-ID: <23333.c289037848@nixpkgs.nixlore.dev>
In-Reply-To: <23333@nixpkgs.nixlore.dev>
References: <23333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23333#issuecomment-289037848
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this latest version of the PR the environment variable `QT_QPA_PLATFORMTHEME` is not set in the wrapper anymore. A module is added for that. In `configuration.nix` it is enough to set
```
  programs.qt5ct.enable = true;
```
to enable the Qt5 Configuration Tool.

I have tested on a virtual machine and it works for me.
