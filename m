From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: mkdir /run/user/0
Date: Fri, 06 May 2016 21:04:02 +0000
Message-ID: <14759.c217558016@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759#issuecomment-217558016
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I can still reproduce it. I install using `nixos-minimal-16.03.581.e409886-x86_64` (for whatever reason it seems to happen a lot more under minimal then under graphical). I basically follow the steps outlined in "Chapter 2. Installing NixOS". At the `configuration.nix` step, I do the minimal required thing suggested by the documentation, which is uncommenting the `boot.loader.grub.device`.

It does smell like some kind of a race to me where for some reason a package is needing the directory before systemd has been setup or started, but I don't know what's actually going on, so that could be way off.
