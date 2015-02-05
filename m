From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch default llvm to 3.5
Date: Thu, 05 Feb 2015 12:27:43 +0000
Message-ID: <6133.c73038419@nixpkgs.nixlore.dev>
In-Reply-To: <6133@nixpkgs.nixlore.dev>
References: <6133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6133#issuecomment-73038419
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks all Haskell packages that rely on LLVM because version 3.5 is incompatible with current  versions of GHC: https://github.com/NixOS/nixpkgs/issues/6169.

Failing builds: 
- http://hydra.cryp.to/build/536535/nixlog/1/raw
- http://hydra.cryp.to/build/536650/nixlog/1/raw
- http://hydra.cryp.to/build/536741/log/raw
