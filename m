From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Amazon_AMIs_seem_to_expect_=E2=89=A5_20GB_of_EBS_storage?=
Date: Mon, 02 May 2016 14:07:07 +0000
Message-ID: <15148.c216244936@nixpkgs.nixlore.dev>
In-Reply-To: <15148@nixpkgs.nixlore.dev>
References: <15148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15148#issuecomment-216244936
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the EC2 error is wrong, since the snapshot snap-7ef6f293 has a volume size of 3 GB (probably the `diskSize` of 2048 in `nixos/maintainers/scripts/ec2/amazon-image.nix` plus some padding). But apparently the size in the block device mapping is used as a minimum rather than as a default.
