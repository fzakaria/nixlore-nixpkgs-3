From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: detect brcmfmac requirement
Date: Mon, 21 Sep 2015 05:41:48 +0000
Message-ID: <9971.c141881349@nixpkgs.nixlore.dev>
In-Reply-To: <9971@nixpkgs.nixlore.dev>
References: <9971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9971#issuecomment-141881349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is really needed, or rather the overall approach in this file:
1. `<nixos/modules/hardware/network/broadcom-43xx.nix>` just sets `enableAllFirmware = true;` which is _unconditionally_ pushed into the output anyway through the `not-detected.nix` import. https://github.com/NixOS/nixpkgs/pull/9971/files#diff-14ed97ea0350115b36b0b8d884db5667L256
2. The module is available, so it should be auto-loaded by kernel (when needed) even without specifying it explicitly, wouldn't it?
