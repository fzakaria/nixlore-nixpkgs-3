From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel.nix: boot.vesa implies nomodeset
Date: Fri, 14 Jun 2019 09:36:56 +0000
Message-ID: <63090.c502042560@nixpkgs.nixlore.dev>
In-Reply-To: <63090@nixpkgs.nixlore.dev>
References: <63090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63090#issuecomment-502042560
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was before working kernel mode setting! And before UEFI which affects early initialisation of the display.

(and in the meantime I stopped using this area of NixOS boot code)

I would expect that configuring modeset and `fbcon` should provide better options than `vesa` — but I am not sure about virtual machines. I agree that if we do want VESA switching off modeset makes sense.
