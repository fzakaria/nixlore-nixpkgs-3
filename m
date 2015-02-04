From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch default llvm to 3.5
Date: Wed, 04 Feb 2015 13:56:04 +0000
Message-ID: <6133.c72857642@nixpkgs.nixlore.dev>
In-Reply-To: <6133@nixpkgs.nixlore.dev>
References: <6133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6133#issuecomment-72857642
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will test it, but it's not a blocker to merging this PR, as I see the mesa dependency is hard-coded to llvm34.

Related: if someone has an idea about activating RTTI generation for LLVM, it might help a lot. I did try defining `REQUIRES_RTTI=1` with llvm-3.4.2 as suggested by http://llvm.org/docs/Packaging.html, but I was still getting errors about missing typeinfo of LLVM symbols during link-time http://permalink.gmane.org/gmane.linux.distributions.nixos/15912
