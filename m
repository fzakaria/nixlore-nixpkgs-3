From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Tue, 09 Jul 2019 22:27:57 +0000
Message-ID: <61098.c509833282@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098#issuecomment-509833282
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming reading into `nixos/modules/services/networking/dhcpcd.nix`, I think the right way to fix this would be changing `dhcpcd.service` to be `before = ["network-online.target"]`, not `["network.target"]`.

We fixed the cloud-init problem descibed at 48f7778d996fae8ab5e7177ac39ce9e86ed37b9b in 57840dbffb38d6717130bf446935beff5bb12dfe by setting `wants = ["network-online.target"]`, so `network.target` (and systemd-user-sessions too) should be reached quite quickly.

Can you check if changing `dhcpcd.service` works for you?

cc @vincentbernat
