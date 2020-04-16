From: "geekware" <geekware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium extension that uses native messaging does not work
Date: Thu, 16 Apr 2020 10:03:29 +0000
Message-ID: <85342.c614548670@nixpkgs.nixlore.dev>
In-Reply-To: <85342@nixpkgs.nixlore.dev>
References: <85342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85342#issuecomment-614548670
X-GitHub-Login: geekware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I make test with:

```
{ config, pkgs, lib, ... }:

with lib;

{
environment.systemPackages = (with pkgs; [
    chromium
    xdg-desktop-portal-kde
    plasma-browser-integration
    plasma-integration
  ]);

  programs.chromium = {
    enable = true;
    extensions = [
      "cimiefiiaegbelhefglklhhakcgmhkai" # Plasma integration
    ];
  };

  environment.etc."chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json".source = "${pkgs.plasma-browser-integration}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";

}

```

in `configuration.nix`.

The same error.
