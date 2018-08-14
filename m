From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic/switch_root issue
Date: Tue, 14 Aug 2018 11:37:11 +0000
Message-ID: <26585.c412842731@nixpkgs.nixlore.dev>
In-Reply-To: <26585@nixpkgs.nixlore.dev>
References: <26585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26585#issuecomment-412842731
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks weird: nothing looks wrong in the logs until this `switch_root` is called and fails.

I guess you no longer have `/nix/store/slgp4sc5lmqnxyjz4p2n9f5wxbc4ajzs-nixos-system-nixos-virtualbox-17.03.1316.412b0a17aa/init` or the included `hardware-configuration.nix`? If you had `hardware-configuration.nix`, it'd be possible to try to reproduce this issue by checking out nixpkgs at 412b0a17aa, but… :/
