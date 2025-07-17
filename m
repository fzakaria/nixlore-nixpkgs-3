From: "cdenneen" <cdenneen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Thu, 17 Jul 2025 20:36:20 +0000
Message-ID: <23926.c3085398224@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-3085398224
X-GitHub-Login: cdenneen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-collect-garbage --delete-old seems to only cleanup nix store not /boot partition... so there are remaining kernels in /boot/kernels that need to be cleaned up. for example currently I am on 6.12.36... it's trying to upgrade to 6.12.37 but disk is filling because 6.12.26 is still there from > 30 days
