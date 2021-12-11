From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Sat, 11 Dec 2021 15:49:28 +0000
Message-ID: <40388.c991690279@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-991690279
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To upgrade NixOS from 21.05 to 21.11

It seems that we need to change it to (the same but without the space)

```nix
{
  # ...
  boot.kernelParams = [
    "acpi_osi=!acpi_osi=\"Windows 2009\""
  ];
  # ...
}
```
