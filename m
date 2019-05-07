From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Tue, 07 May 2019 21:13:00 +0000
Message-ID: <61098.c490257402@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098#issuecomment-490257402
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of patching the upstream unit which causes an unecessarry mass rebuild, we can override it within the systemd nixos module
https://github.com/NixOS/nixpkgs/blob/15d6b7740200bd22bbb0659ab41792b6c93017d3/nixos/modules/system/boot/systemd.nix#L921
