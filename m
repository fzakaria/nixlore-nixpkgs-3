From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-packages: get rid of extra build depedencies for manpages
Date: Thu, 13 Jul 2017 09:27:17 +0000
Message-ID: <26818.c315024310@nixpkgs.nixlore.dev>
In-Reply-To: <26818@nixpkgs.nixlore.dev>
References: <26818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26818#issuecomment-315024310
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe this approach to override `.outputs` is too hacky.  There might be more places that assume all outputs come from the same derivation, perhaps even in Hydra.  (Just the web UI just shows the derivation and output paths.)

We certainly want to unblock the channel fast &ndash; any immediate ideas?  If not, I'd probably mark this `llvmPackages` set without `recurseForDerivations` and add a parallel set where `llvm` isn't hacked this way.
