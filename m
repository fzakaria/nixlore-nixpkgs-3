From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 09:37:38 +0000
Message-ID: <23050.c281617750@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281617750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer did the uuid of your partition change? `ls -la /dev/disk/by-uuid`
These should match with your device attributes in `hardware-configuration.nix`:
```
  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/A767-904A"; # <-- might have change after disk upgrade
      fsType = "vfat";
    };
```
