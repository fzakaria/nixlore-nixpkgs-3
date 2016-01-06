From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Wed, 06 Jan 2016 08:47:29 +0000
Message-ID: <11740.c169268705@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169268705
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what's not clear about libglx; I believe the state is this:

our X server has its own libglx implementation, and in addition it is set up to search for modules in `/run/opengl-driver/lib/xorg/modules/extensions` where the proprietary drivers are supposed to install their libglx versions. It is nixos who does the switching. (Therefore you're correct that fglrx switching script would better not be installed.)
