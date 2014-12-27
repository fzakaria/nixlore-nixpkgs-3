From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does it make sense for propagatedBuildInputs to get written out in fixupPhase?
Date: Sat, 27 Dec 2014 20:33:55 +0000
Message-ID: <5483.c68189432@nixpkgs.nixlore.dev>
In-Reply-To: <5483@nixpkgs.nixlore.dev>
References: <5483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5483#issuecomment-68189432
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know where we would put it best; perhaps a special phase. If we put it into `postInstall` instead, then there will be people with custom install phases who don't have it run. Propagation is specified explicitly, so everyone should want to have those `nix-support/` files generated.
