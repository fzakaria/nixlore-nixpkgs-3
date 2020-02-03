From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix boot.loader.grub.extraFiles when used with mirroredBoots
Date: Mon, 03 Feb 2020 23:46:56 +0000
Message-ID: <77594.c581674408@nixpkgs.nixlore.dev>
In-Reply-To: <77594@nixpkgs.nixlore.dev>
References: <77594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77594#issuecomment-581674408
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it on my system with /boot[1-6] and mirrored boot configured following way:

```
boot.loader.grub.mirroredBoots = [
    { devices = [ "nodev" ]; path = "/boot1"; efiSysMountPoint = "/boot1"; }
    { devices = [ "nodev" ]; path = "/boot2"; efiSysMountPoint = "/boot2"; }
    { devices = [ "nodev" ]; path = "/boot3"; efiSysMountPoint = "/boot3"; }
    { devices = [ "nodev" ]; path = "/boot4"; efiSysMountPoint = "/boot4"; }
    { devices = [ "nodev" ]; path = "/boot5"; efiSysMountPoint = "/boot5"; }
    { devices = [ "nodev" ]; path = "/boot6"; efiSysMountPoint = "/boot6"; }
  ];
```

It successfully generates entries in grub & copies files.
