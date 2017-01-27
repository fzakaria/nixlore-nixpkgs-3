From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Fri, 27 Jan 2017 19:41:34 +0000
Message-ID: <22211.c275755562@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-275755562
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would undo https://github.com/NixOS/nixpkgs/issues/15148 which I don't think is a good idea.

You can increase the root size by setting `deployment.ec2.ebsInitialRootDiskSize` in NixOps. But you can't *decrease* it, so it makes sense to have the default AMI size small. (We could set a default value for `deployment.ec2.ebsInitialRootDiskSize` though.)
