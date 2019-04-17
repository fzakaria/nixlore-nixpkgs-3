From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't remove channel with nix-channel
Date: Wed, 17 Apr 2019 19:56:05 +0000
Message-ID: <54313.c484237638@nixpkgs.nixlore.dev>
In-Reply-To: <54313@nixpkgs.nixlore.dev>
References: <54313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54313#issuecomment-484237638
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this command 
`nix-shell -p nix-info --run "nix-info -m"`

show me `nixos-unstable` and the `unstable` channel

```
 - channels(pinage404): `"nixos-18.09.2505.46d3867a08a, nixos-unstable-19.09pre174426.acbdaa569f4, unstable"`
---------------------------------------------------------------------------------------------------^
```

The real problem is when i search a package using `nox` i have twice the package in the unstable

```
nox vivaldi
Refreshing cache
1 vivaldi-2.3.1440.60-1 (nixos-unstable.vivaldi)
    A Browser for our Friends, powerful and personal
2 vivaldi-ffmpeg-codecs-72.0.3626.122 (nixos-unstable.vivaldi-ffmpeg-codecs)
    Additional support for proprietary codecs for Vivaldi
3 vivaldi-2.3.1440.60-1 (nixos.vivaldi)
    A Browser for our Friends, powerful and personal
4 vivaldi-ffmpeg-codecs-72.0.3626.122 (nixos.vivaldi-ffmpeg-codecs)
    Additional support for proprietary codecs for Vivaldi
5 vivaldi-2.0.1309.29-2 (unstable.vivaldi)
    A Browser for our Friends, powerful and personal
6 vivaldi-ffmpeg-codecs-69.0.3497.73 (unstable.vivaldi-ffmpeg-codecs)
    Additional support for proprietary codecs for Vivaldi
Packages to install:
```
