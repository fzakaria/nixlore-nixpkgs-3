From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Sat, 24 Feb 2018 10:56:48 +0000
Message-ID: <35374.c368220000@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374#issuecomment-368220000
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem with `LD_LIBRARY_PATH` is that some programs randomly decide to change this variable in a weird way but expect that they will still be able to find all the system libraries including `libGL`. Special-case side-channel variables are much less likely to be manipulated.
