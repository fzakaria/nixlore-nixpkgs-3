From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix update script for multiviewer-for-f1 enable GPU acceleration and update to v2.16.1
Date: Tue, 03 Nov 2026 23:35:33 +0000
Message-ID: <579987.c6618248636@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987#issuecomment-6618248636
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103233533.ImE5vvFsEyMqA-2ibUrFIIvByg3Vmc3wBu8SVbt7aj4@z>

We are waiting for someone with commit rights to approve this as the update script and maintainer list is being changed. Future updates should be faster again.

Nix being Nix you can use overrides to update manually and not be stuck to the Flatpak or version in this repo. Something along the lines of:
```nix
(multiviewer-for-f1.overrideAttrs {
  version = "2.18.0";
  src = fetchurl {
    url = "https://releases.multiviewer.app/v/2.18.0/1/MT9RJ4UDEUWKClJTpoCwJiLc5qN5kisi/multiviewer_2.18.0_amd64.deb";
    hash = "sha256-E8taLBIANpi7oVKBvpV84UQgw81/44LtgYTVIzCsjc8=";
  };
})
```

For later versions: change the version field and update the URL to the URL of the new .deb download, then rebuild. You'll get an error that the hashes don't match; fill the new hash from said error message in into your config and rebuild again, which should now succeed. Hope that helps!
