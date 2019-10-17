From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Thu, 17 Oct 2019 17:26:38 +0000
Message-ID: <21439.c543278802@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-543278802
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `conflicts` between services and `nixos-rebuild switch` was allways little buggy #30972.

Tha main reason is part of https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L170-L268, which restart `getty.target` on switch if I recall correctly. Maybe setting `X-RestartIfChanged` to `no` on `getty.target` could fix it. I didn't think of it two years ago.
