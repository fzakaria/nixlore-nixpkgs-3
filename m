From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Installing VirtualBox on NixOS
Date: Wed, 01 Feb 2017 16:01:47 +0000
Message-ID: <13267.c276697130@nixpkgs.nixlore.dev>
In-Reply-To: <13267@nixpkgs.nixlore.dev>
References: <13267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13267#issuecomment-276697130
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the stable channel, I just did the following to get `VBoxManage` to work. It was not on the wiki, nor on any github issue:

```nix
environment.systemPackages = [ virtualboxHardened ];
services.virtualbox.host = { enable = true; enableHardening = false; };
security.setuidPrograms = [ "VirtualBox" "VBoxManage" ];
```

The `setuidPrograms` line is meant to allow non-root users to start virtualbox, and is set at install on recent channels (although `VBoxManage` doesn't seem to be in that package for some reason. This should be tested against a recent unstable).

I guess another way would be to install `virtualBox`, and set `enableHardening = false`, but this is really documented nowhere.

Another undocumented thing is that one needs both `services.virtualbox.host.…` set, and a package installed: the current wiki page makes it look like the `services.virtualbox` option is enough, but it wasn't in my case.
