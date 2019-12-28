From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix services.xserver.extraLayouts under GNOME 3
Date: Sat, 28 Dec 2019 19:34:28 +0000
Message-ID: <76591.r336927961@nixpkgs.nixlore.dev>
In-Reply-To: <76591@nixpkgs.nixlore.dev>
References: <76591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76591#pullrequestreview-336927961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified in VM that without this patch, the custom layout does not appear in gnome-control-center. With it, it does:

![Screenshot from 2019-12-28 20-32-51](https://user-images.githubusercontent.com/705123/71548617-65ace000-29b1-11ea-8f41-b9ecf2e20564.png)


Using the following config:

```nix
  services.xserver.extraLayouts.custom = {
    description = "my own custom layout";
    symbolsFile = pkgs.fetchurl {
      url = "https://gitlab.epfl.ch/bettens/nixos-profiles/raw/6750def9e2b5f44276df9538c8cf9b88c0e385ba/segments/custom-layout/symbols/custom";
      hash = "sha256-95VFh6t/jthUde5fuiY+zVFbCExJrWTxLcbBA8X3wv4=";
    };
    languages = [ "en" ];
  };
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
