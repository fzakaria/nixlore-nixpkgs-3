From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Thu, 08 Sep 2016 15:50:17 +0000
Message-ID: <16514.c245643362@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-245643362
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an additional commit on top of the work done in #18382 that makes dbus use absolute paths:
[commit](https://github.com/NixOS/nixpkgs/pull/18382/commits/d8287478a95f2f847c3cf7602d318bcfc056b397)

I haven't tested out the restart logic during upgrades yet as I'm generating the VM from the outside using `nixos-rebuild build-vm`, but I'll give that a go during the weekend.
