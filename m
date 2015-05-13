From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size reduction
Date: Wed, 13 May 2015 08:41:15 +0000
Message-ID: <7117.c101576119@nixpkgs.nixlore.dev>
In-Reply-To: <7117@nixpkgs.nixlore.dev>
References: <7117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7117#issuecomment-101576119
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where do you see that 1.2 GB? I don't see it on http://hydra.nixos.org/job/nixos/trunk-combined/nixos.closures.ec2.x86_64-linux#tabs-charts.

Regarding kernel modules, we could either build a kernel with a much smaller configuration, or use `makeModulesClosure` to include only required modules in the system closure.
