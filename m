From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Wed, 09 Aug 2017 13:14:25 +0000
Message-ID: <25185.c321251404@nixpkgs.nixlore.dev>
In-Reply-To: <25185@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#issuecomment-321251404
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note for a future improvement or someone else that encounters this. 

The command `die()` is not accessible when using `buildEnv`. Therefore, when you wrap things from `buildEnv` you may get `nix-support/setup-hook: line 7: die: command not found`.
