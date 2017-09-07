From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Thu, 07 Sep 2017 11:34:58 +0000
Message-ID: <24711.c327773675@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-327773675
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also just leave it running and run something silly like `primusrun glxinfo`, so bumblebee loads the driver and once glxinfo has completed it notices that nothing's using the discrete graphics anymore and turns them off.

Alternatively, you can leave bumblebee out of it and just talk to bbswitch directly like when turning the card on beforehand (which is probably more efficient), something like (untested)

```nix
{
systemd.services.turn-card-off-after-dm = {
  wantedBy = [ "display-manager.service" ];
  after = [ "display-manager.service" ];
  serviceConfig.type = "oneshot";
  serviceConfig.ExecStart = "${config.boot.kernelPackages.bbswitch}/bin/discrete_vga_poweroff";
};
}
```

In any case, I don't think stopping and starting bumblebee should really be necessary.
