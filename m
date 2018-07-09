From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System mostly broken after nix-channel --update
Date: Mon, 09 Jul 2018 13:50:17 +0000
Message-ID: <42831.c403485970@nixpkgs.nixlore.dev>
In-Reply-To: <42831@nixpkgs.nixlore.dev>
References: <42831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42831#issuecomment-403485970
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is your VM by chance booting in UEFI mode? I have seen a few times in the past (but never reliably) that ```systemd-boot``` would get confused and create new boot entries that were not actually used, so rebooting would give you an older generation instead which would manifest itself in tons of services being triggered when you ```nixos-rebuild switch``` into a new config.
