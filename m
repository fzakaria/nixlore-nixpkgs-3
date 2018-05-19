From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to revive rpm-14.3 alongside rpm-14.4
Date: Sat, 19 May 2018 15:43:00 +0000
Message-ID: <40683.c390413316@nixpkgs.nixlore.dev>
In-Reply-To: <40683@nixpkgs.nixlore.dev>
References: <40683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40683#issuecomment-390413316
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a set of NixPkgs for your organization and would like to globally hold back RPM, you can use an overlay like this:

```
# ~/.config/nixpkgs/overlays/rpm-overlay.nix
self: super: {
  rpm = super.rpm.overrideAttrs (oldAttrs: rec {
    name = "rpm-${version}";
    version = "4.13.0.1";
    src = super.fetchurl {
      url = "http://ftp.rpm.org/releases/rpm-4.13.x/rpm-${version}.tar.bz2";
      sha256 = "27fc7ba7d419622b1ce34d6507aa70b0808bc344021d298072a0c2ec165f9b0d";
    };
  });
}
```

Then `nix-build . -A rpm` will give you rpm 4.13, and anywhere you've specified `rpm` you'll get the older one.

If it's just needed for this 1 package, you could just put the override within this one package.

If the RPM upgrade represents a legitimate major version with backwards incompatibility and there are potentially many upstream users who would like to use the older one, NixPkgs does keep around multiple versions for these cases.  There's a section in the NixPkgs manual that describes why we prefer to keep as few versions around as possible:
https://nixos.org/nixpkgs/manual/#sec-versioning
