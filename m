From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-install cannot run unattended because interactive passwd
Date: Tue, 20 Feb 2018 00:59:24 +0000
Message-ID: <14312.c366837936@nixpkgs.nixlore.dev>
In-Reply-To: <14312@nixpkgs.nixlore.dev>
References: <14312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14312#issuecomment-366837936
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a PR welcome? Also would be great to document at https://nixos.org/nixos/manual/index.html#sec-installation
 
~~Looking for the most elegant workaround for this in a packer build based roughly on https://github.com/oxdi/nixos... `mutableUsers` seemed to work but then the build failed. I'll try a couple other things but the feedback loop is slow.~~ see update below

> Doesn't it already not ask the root password if the script is running non-interactively (i.e. stdin is not a terminal)?

So basically calling `nixos-install` from a script? Or do you need to do something to close off stdin (e.g. https://superuser.com/questions/813472/how-do-i-close-stdin-in-a-shell-script)?

UPDATE: seems that `mutableUsers` did work - ~~it's just that packer is having trouble moving on. I'll keep fiddling...~~ eventually had better luck with https://github.com/nrolland/nixos-packer
