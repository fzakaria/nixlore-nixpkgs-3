From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Wed, 25 Apr 2018 18:22:33 +0000
Message-ID: <24711.c384386086@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-384386086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann
From what I understood when looked at https://github.com/NixOS/nixpkgs/pull/33624 is that it only supported Optimus (muxless) graphics. For that case there is currently an another alternative option https://nixos.wiki/wiki/Nvidia_Optimus

@saksmt 

> did you manage to find any acceptable solution to use only nvidia card for everything without integrated card at all? (have same hardware myself)

We need more info about your hardware and what you're trying to achive. If you have a desktop or laptop with complete nvidia card (i.e. non muxless, with framebuffer and wireout to physical video port), then just set it to be primary card (via laptop BIOS, kernel options etc) and configure NixOS like told in manual https://nixos.org/nixos/manual/#idm140737316313424
