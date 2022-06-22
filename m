From: "naufik" <naufik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Wed, 22 Jun 2022 14:03:00 +0000
Message-ID: <26722.c1163141138@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1163141138
X-GitHub-Login: naufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22.05, I managed to have a minimal nixos-branded plymouth password prompt using the following config:

```nix
{config, pkgs, lib, ...}:
{
  # ...
  boot.plymouth = {
    enable = true;
    theme = "breeze";
  };

  boot.initrd.systemd.enable = true;
}
```

The text "Starting Plymouth" appears beforehand, and afterwards a graphical prompt appears.

According to the [documentation](https://search.nixos.org/options?channel=22.05&show=boot.plymouth.themePackages&from=0&size=50&sort=relevance&type=packages&query=boot.plymouth) for `boot.plymouth.themePackages` a package is only specified by default for theme "breeze".

I got the same result from testing the code [above](https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1147735675), getting a text prompt after "Starting Plymouth". So potentially it's the default theme `"bgrt"` not including a graphical prompt.
