From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Wed, 09 Nov 2016 10:54:12 +0000
Message-ID: <11762.c259386906@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-259386906
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building `ghc` without the "no-response-file" patch in https://github.com/NixOS/nixpkgs/commit/d41c66097ef9844baf8d3e1b860cc21eb8f1565d, and the build is still broken even after 1ad1edbb32ce01ba8b47d8e8dad357b0edd6a4dc: http://hydra.cryp.to/build/2053991/nixlog/2/raw. The error looks like some "-L<path>" argument passed during the build isn't translated into an "rpath" linker argument to hard-code the path.
