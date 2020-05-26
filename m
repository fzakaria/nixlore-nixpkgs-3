From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 26 May 2020 12:51:00 +0000
Message-ID: <79370.c634004481@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-634004481
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm seeing serious issues with a missing fdt. I'm trying to track it down now, it might be due to me re-basing these patches wrong.

I've found the error, filtered/overlaid dtbs are placed in `/boot/nixos/$out/dtbs/vendor/whatever.dtb`, whereas the search path is `/boot/nixos/$out/vendor/whatever.dtb`. I'll propose a fix shortly.
