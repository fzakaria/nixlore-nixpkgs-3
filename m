From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connecting an Android MTP device fails
Date: Mon, 21 Oct 2019 16:58:38 +0000
Message-ID: <71509.c544608967@nixpkgs.nixlore.dev>
In-Reply-To: <71509@nixpkgs.nixlore.dev>
References: <71509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71509#issuecomment-544608967
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like a udev rules issue? Could you try adding this to your config:

```
services.udev.packages = [ pkgs.android-udev-rules ];
```
