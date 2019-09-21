From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.33 -> 1.1
Date: Sat, 21 Sep 2019 03:24:15 +0000
Message-ID: <69182.r291448582@nixpkgs.nixlore.dev>
In-Reply-To: <69182@nixpkgs.nixlore.dev>
References: <69182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69182#pullrequestreview-291448582
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm seeing upstream uses the meson build system, can you port to using this?

I know for sure we'll need to disable the tests.
```
mesonFlags = [
  "-Dtests=false"
];
```

Can you also add the udev rules to the wacom module?
I believe it should be as simple as adding this package at
https://github.com/NixOS/nixpkgs/blob/d8adf06d355e9f49c86089c7231202094f4ede05/nixos/modules/services/x11/hardware/wacom.nix#L41
