From: "farukc" <farukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOS on Hyper-v
Date: Mon, 07 Dec 2015 14:29:21 +0000
Message-ID: <9899.c162539673@nixpkgs.nixlore.dev>
In-Reply-To: <9899@nixpkgs.nixlore.dev>
References: <9899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9899#issuecomment-162539673
X-GitHub-Login: farukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that adding the drivers to your .nix file resolves the issue and wanted to share the line added : 
`boot.initrd.kernelModules = ["hv_vmbus" "hv_storvsc"];`
