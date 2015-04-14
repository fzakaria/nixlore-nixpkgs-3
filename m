From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Tue, 14 Apr 2015 12:28:04 +0000
Message-ID: <7370.c92792676@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-92792676
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my only concern is that we can have a single AMI that supports both NixOps and configuration from user data. Note that `nixos/modules/virtualisation/ec2-data.nix` won't be bothered by a Nix expression in the metadata since it greps for some specific lines (e.g. starting with `SSH_HOST_DSA_KEY:`). But `amazon-hvm-userdata-config.nix` will barf on NixOps' metadata, I guess.

(It would probably be good to move `amazon-hvm-userdata-config.nix` to `nixos/modules/virtualisation/ec2-data.nix` so that we have only one place that deals with user data.)
