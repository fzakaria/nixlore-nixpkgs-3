From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sun, 24 Jan 2016 07:36:26 +0000
Message-ID: <7701.c174263133@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-174263133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice simple change for the `out.out.out` problem. As for the `addPassthru` function, I rather doubt the use of adding passthru to every output. It's also worth to measure the impact on evaluation for such changes (CPU and RAM).

And, the simple revert you did gets back to a half-merged state. Currently I see no sense in combining `pkgOutputFun` and `config.environment.outputsToLink`.
