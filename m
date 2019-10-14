From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: Add Raspberry Pi 4 build
Date: Mon, 14 Oct 2019 00:13:13 +0000
Message-ID: <70796.c541473191@nixpkgs.nixlore.dev>
In-Reply-To: <70796@nixpkgs.nixlore.dev>
References: <70796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70796#issuecomment-541473191
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there's changes missing for an sd-image to work. Though I won't have the time to do that until after NixCon.

 * https://github.com/NixOS/nixpkgs/blob/dd050270c78a0e214ed7cb9e25bae43b45406473/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix#L52-L55

Around there the u-boot for raspberry 4 will need to be copied, and config.txt will need to be extended to configure per-generation around here:

 * https://github.com/NixOS/nixpkgs/blob/dd050270c78a0e214ed7cb9e25bae43b45406473/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix#L39

Once done, a build of the generic sd image, with the generic latest kernel, and hopefully it works.
