From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is not overriding/specializing a systemd template unit file
Date: Mon, 06 Sep 2021 10:36:42 +0000
Message-ID: <80933.c913542737@nixpkgs.nixlore.dev>
In-Reply-To: <80933@nixpkgs.nixlore.dev>
References: <80933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-913542737
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working around this by templating the unit files myself:

```
  systemd.services.systemd-nspawn-irdest-monitor.wantedBy = [ "machines.target" ];
  systemd.services.systemd-nspawn-yuka-monitor.wantedBy = [ "machines.target" ];
  systemd.services.systemd-nspawn-lara-cctv.wantedBy = [ "machines.target" ];

  systemd.packages = [
    (pkgs.runCommandNoCC "machines" {
      preferLocalBuild = true;
      allowSubstitutes = false;
    } ''
      mkdir -p $out/etc/systemd/system
      sed "s/%i/irdest-monitor/g" ${pkgs.systemd}/example/systemd/system/systemd-nspawn@.service > $out/etc/systemd/system/systemd-nspawn-irdest-monitor.service
      sed "s/%i/yuka-monitor/g" ${pkgs.systemd}/example/systemd/system/systemd-nspawn@.service > $out/etc/systemd/system/systemd-nspawn-yuka-monitor.service
      sed "s/%i/lara-cctv/g" ${pkgs.systemd}/example/systemd/system/systemd-nspawn@.service > $out/etc/systemd/system/systemd-nspawn-lara-cctv.service
    '')
  ];
```

Note that there is an override for the `systemd-nspawn@.service` unit in `nixos/modules/system/boot/systemd-nspawn.nix` (removing the `-U` flag from the command) which will not get applied to these units. However my containers worked fine without this override.
