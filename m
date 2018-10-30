From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fileSystems option does not change fstab outside of hardware-configuration.nix
Date: Tue, 30 Oct 2018 00:40:07 +0000
Message-ID: <49337.c434131038@nixpkgs.nixlore.dev>
In-Reply-To: <49337@nixpkgs.nixlore.dev>
References: <49337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49337#issuecomment-434131038
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was not able to reproduce. Steps taken:

- umount /opt
- cut & paste /opt mount from hardware-configuration.nix to configuration.nix:
  fileSystems."/opt" =
    { device = "extra/opt";
      fsType = "zfs";
    };
- nixos-rebuild test
- ls /opt # everything is there

Any other details you could provide?
