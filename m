From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Sun, 13 Oct 2019 20:35:31 +0000
Message-ID: <71002.c541456983@nixpkgs.nixlore.dev>
In-Reply-To: <71002@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#issuecomment-541456983
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to combine these two call packages in all-packages.nix:
mythtv = libsForQt5.callPackage ../applications/video/mythtv { };

mythtv = callPackage  ../applications/video/mythtv {    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;  };

However I don't know how to do this.
