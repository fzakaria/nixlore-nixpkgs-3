From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Mon, 14 Oct 2019 23:20:33 +0000
Message-ID: <71002.c541970968@nixpkgs.nixlore.dev>
In-Reply-To: <71002@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#issuecomment-541970968
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

` { libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl; };` is just an attribute set (think dictionary in other languages) that is being passed to a function. Just fill the parameter with the values you need.

```
mythtv = libsForQt5.callPackage ../applications/video/mythtv {
  libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
 };
