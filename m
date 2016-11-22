From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option hardware.amdHybridGraphics.disable does not work
Date: Tue, 22 Nov 2016 09:18:48 +0000
Message-ID: <19775.c262187624@nixpkgs.nixlore.dev>
In-Reply-To: <19775@nixpkgs.nixlore.dev>
References: <19775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19775#issuecomment-262187624
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to my `configuration.nix` fixed the problem I explained in the initial issue btw. I'd have created a PR to apply the changes to `amd-hybrid-graphics.nix` by now but I'm still somewhat confused with regards to the requirements for testing changes when submitting a PR...
```
  hardware.amdHybridGraphics.disable = true;
  systemd.services."amd-hybrid-graphics".requires = ["vgaswitcheroo.path"];
  systemd.services."amd-hybrid-graphics".wantedBy = lib.mkForce [];
  systemd.services."amd-hybrid-graphics".before = ["systemd-vconsole-setup.service" "display-manager.service"];
  systemd.paths."vgaswitcheroo".pathConfig.PathExists = "/sys/kernel/debug/vgaswitcheroo/switch";
  systemd.paths."vgaswitcheroo".pathConfig.Unit = "amd-hybrid-graphics.service";
  systemd.paths."vgaswitcheroo".wantedBy = ["multi-user.target"];
```
