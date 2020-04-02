From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop crashes when attempting to attach a file on KDE system
Date: Thu, 02 Apr 2020 20:30:20 +0000
Message-ID: <83544.c608082832@nixpkgs.nixlore.dev>
In-Reply-To: <83544@nixpkgs.nixlore.dev>
References: <83544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83544#issuecomment-608082832
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a somewhat common error and it goes undetected because package testers have these gsettings schemas installed on their system. For me, on NixOS, I added this to my `configuration.nix`:

```nix
    environment.extraSetup = ''
      ln -s ${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0 $out/share
    '';
```

If you don't use NixOS, try to follow what's explained [here](https://github.com/NixOS/nixpkgs/issues/16285#issuecomment-370205727).
