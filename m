From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Thu, 02 Apr 2020 19:40:27 +0000
Message-ID: <16460.c608064779@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-608064779
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps anyone, I discovered there's a `swapDevices.*.randomEncryption` option. I don't know if it was there when I first attempted this. I added the following to my configuration.nix and it seems to work (at least with nixos-rebuild switch).

    swapDevices = [
      {
        device = "/dev/disk/by-partuuid/1a2a682c-5001-4088-922e-70819ed67f37";
        randomEncryption.enable = true;
      }
    ];
