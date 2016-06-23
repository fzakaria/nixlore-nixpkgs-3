From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Thu, 23 Jun 2016 20:01:33 +0000
Message-ID: <16460.c228166503@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-228166503
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to take a look at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2.nix and https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh :
The activationScripts are called from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh#L178

Can it be that the `postBootCommand` running `cryptsetup` is causing the hang? (maybe it waits for data from /dev/random or something like this)
