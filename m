From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Terraform 0.9.10
Date: Sat, 01 Jul 2017 13:15:20 +0000
Message-ID: <27003.c312431624@nixpkgs.nixlore.dev>
In-Reply-To: <27003@nixpkgs.nixlore.dev>
References: <27003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27003#issuecomment-312431624
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably switch to a stdenv.mkDerivation as the build is supposed to be driven by the Makefile. At the moment we can get away with emulating what the Makefile does using the postInstall phase in the terraform project but it's probably going to diverge in the next minor where the plugins are loaded dynamically.
