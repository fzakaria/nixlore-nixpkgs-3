From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Wed, 09 Sep 2026 18:04:04 +0000
Message-ID: <560660.c5606472661@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#issuecomment-5606472661
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909180404.JkskiVR5xAZ3ruC0fUiKu0OG1nGBkMwfAilINV66cP0@z>

I'm on a machine with wired interfaces, and at least there, setting:
```nix
{
      services.udev.packages = [
        (pkgs.writeTextFile {
          name = "99-zzz-59-supplicant.rules";
          destination = "/etc/udev/rules.d/99-zzz-59-supplicant.rules";
          text = ''
            # Wired interfaces have no DEVTYPE; the device link excludes virtual ones.
            ACTION=="add", SUBSYSTEM=="net", ATTR{type}=="1", ENV{DEVTYPE}=="", TEST=="device", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
          '';
        })
      ];
      systemd.services."supplicant-lan@".wantedBy = lib.mkForce [ "sys-subsystem-net-devices-%i.device" ];
}
```

Does not suffice to make sure that the supplicant starts for my Ethernet interfaces. Am I missing something?
