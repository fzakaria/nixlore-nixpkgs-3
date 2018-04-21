From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: Provide package with plugins
Date: Sat, 21 Apr 2018 01:43:59 +0000
Message-ID: <38313.c383258355@nixpkgs.nixlore.dev>
In-Reply-To: <38313@nixpkgs.nixlore.dev>
References: <38313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38313#issuecomment-383258355
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank for the contribution, but this is just too specific for us to support. You can always accomplish this with a package override (https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides):

```nix
{
  packageOverrides = pkgs: {
    dwarf-fortress = pkgs.dwarf-fortress-packages.dwarf-fortress.overrideAttrs (o: {
      enableDFHack = true;
      enableSoundSense = true;
      enableStoneSense = true;
      themes = {
        "phoebus" = pkgs.dwarf-fortress-packages.phoebus-theme;
        "cla" = pkgs.dwarf-fortress-packages.cla-theme;
      };
    });
  };
}
```
