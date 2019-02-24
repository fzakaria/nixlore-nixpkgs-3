From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hdaps: automatically enable the hdapsd kernel module
Date: Sun, 24 Feb 2019 19:09:59 +0000
Message-ID: <56309.c466806509@nixpkgs.nixlore.dev>
In-Reply-To: <56309@nixpkgs.nixlore.dev>
References: <56309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56309#issuecomment-466806509
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the right solution is to rename the module from hdapsd to hdaps.
This is the expected name by hdapsd:
https://github.com/evgeni/hdapsd/blob/3ca4b1a9150514f8e92190d3b43da5aab1244ef9/src/hdapsd.c#L662
The renaming is purely artificial:
https://github.com/NixOS/nixpkgs/blob/e2474d714c010f31b874e146a3781b6cd1c08207/pkgs/os-specific/linux/tp_smapi/default.nix#L29
installs `hdaps.ko` as `hdapsd.ko`.
It could even be a typo.
