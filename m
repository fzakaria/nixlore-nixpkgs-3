From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest AMI doesn't resize root partition to match volume size
Date: Fri, 02 Feb 2018 20:54:28 +0000
Message-ID: <34538.c362704368@nixpkgs.nixlore.dev>
In-Reply-To: <34538@nixpkgs.nixlore.dev>
References: <34538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34538#issuecomment-362704368
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, this is the issue:

https://github.com/NixOS/nixpkgs/blob/eddf30cc93e1b778b6bc10d0eb1bb175385d034f/nixos/modules/virtualisation/amazon-image.nix#L92-L96

Probably just needs to expand the pattern, or use a more robust heuristic to talk about devices.
