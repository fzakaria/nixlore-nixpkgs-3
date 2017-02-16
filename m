From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-init NixOS module: fix (I think) race condition with network
Date: Thu, 16 Feb 2017 20:21:43 +0000
Message-ID: <22869.c280447817@nixpkgs.nixlore.dev>
In-Reply-To: <22869@nixpkgs.nixlore.dev>
References: <22869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22869#issuecomment-280447817
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused because that test is clearly waiting for `sshd.service` [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/ec2.nix#L101), and I've forced my `nixos-rebuild` service to run `before` (in the `systemd` sense) `sshd.service`, but somehow our `waitForUnit("sshd.service")` passes with no sign of `nixos-rebuild` in the log. Am I misusing/misunderstanding `systemd` unit ordering somehow?
