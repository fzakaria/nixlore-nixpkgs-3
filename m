From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Sun, 25 Jun 2017 09:18:24 +0000
Message-ID: <22211.c310891877@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-310891877
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently experimenting with NixOS on AWS and just ran into this issue. I'm not using nixops and would like to increase the root partition. This seems to be possible by modifying the EBS Volume via the AWS console. However I have not yet figured out what I need in my `configuration.nix` so the root partition can make use of the additionally allocated space.
Edit: I've found that `autoResize` should be enabled, but `nixos-rebuild switch` doesn't seem to care.
Edit2: `autoResize` works fine for me since #26912
