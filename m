From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gmp 5.1.3 won't build on darwin
Date: Thu, 15 May 2014 18:03:57 +0000
Message-ID: <2651.c43244043@nixpkgs.nixlore.dev>
In-Reply-To: <2651@nixpkgs.nixlore.dev>
References: <2651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2651#issuecomment-43244043
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is either GMP's fault for not correctly building with clang, or clang's fault for being too strict about what ASM it will accept. My solution is to import the `gmp` closure on Hydra, then rebuild everything using that. Since it includes a functional and recent gcc, it seems to work fine.
