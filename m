From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 23 Aug 2019 08:56:06 +0000
Message-ID: <65069.c524233780@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-524233780
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another blind guess: /dev/lp0 seems to not exist anymore, but if your printer is the canon at `Bus 001 Device 002: ID 04a9:26da Canon, Inc. LBP3010B printer` then it is the one behind the `/dev/bus/usb/001/002` dev mountpoint.

You can try to use that with `ccpdadmin`, as in `ccpdadmin -p LBP3050 -o /dev/bus/usb/001/002`.

Now, if you prefer you can setup an alias with udev rules, so the numbers remain consistent when you use another usb port or hub. See last post of https://bbs.archlinux.org/viewtopic.php?id=204625.
