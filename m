From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] [WIP] X11 updates and refactor
Date: Thu, 27 Dec 2018 05:26:59 +0000
Message-ID: <48549.c450077466@nixpkgs.nixlore.dev>
In-Reply-To: <48549@nixpkgs.nixlore.dev>
References: <48549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48549#issuecomment-450077466
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok Everything else works great as far as I can tell! In fact, the update to xf86-video-amdgpu fixes some minor bugs on my end. I tested a few games, emulators, and other applications like vlc and firefox and didn't find any problems.

I looked further into libXp failing to build, and this is because printproto is only installed if legacy mode is enabled in the configure flags of xorgproto. However, if you use automake with --enable-legacy, it will fail to compile due to an issue with their man pages. I fixed this in my local copy by compiling via Meson instead, by adding meson and ninja to nativeBuildInputs and setting the legacy flag via mesonFlags

EDIT: Here is the patch I used, I'm not sure if this is the proper way of doing things, I'm guessing not because of the notice at the top of the file I edited. Feel free to adapt the changes I made as needed
https://pastebin.com/NRXsae3u
