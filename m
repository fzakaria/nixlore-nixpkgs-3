From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot broken since GRUB update
Date: Sun, 31 Aug 2014 08:54:02 +0000
Message-ID: <3888.c53981681@nixpkgs.nixlore.dev>
In-Reply-To: <3888@nixpkgs.nixlore.dev>
References: <3888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3888#issuecomment-53981681
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robberer The problem is not that the UUID is wrong, but that it's trying to read files from an encrypted drive inside GRUB! There is some logic inside @wkennington's code to check if a drive can be found by "UUID search" inside GRUB, and if so, will not copy the kernel. An encrypted drive still has a UUID, so it tries to use that...
