From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Wed, 29 Apr 2020 11:07:39 +0000
Message-ID: <86212.c621132394@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621132394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might not be too hard.  For smaller version changes I think it should work to put this into `configuration.nix`
```nix
{
  hardware.opengl.package = (pkgs.mesa.overrideAttrs (_a: rec {
    version = "19.2.8";
    src = pkgs.fetchurl {
      url = "https://mesa.freedesktop.org/archive/mesa-${version}.tar.xz";
      sha256 = "0mssds8hdh894vmpqlxfpghdk4m0f2vs17632kh2qhn7ankqzyng";
    };
  })).drivers;
} # wrapper to fix highlighting
```

but e.g. in this example I see that something with patches was changed in the meantime...
