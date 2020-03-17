From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_10: rc3 -> rc4 -> rc5, polly enabled by default
Date: Tue, 17 Mar 2020 23:18:09 +0000
Message-ID: <82781.c600346018@nixpkgs.nixlore.dev>
In-Reply-To: <82781@nixpkgs.nixlore.dev>
References: <82781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82781#issuecomment-600346018
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte can you try
``` shell
$(nix-build -A llvmPackages_10.clang-unwrapped)/bin/clang -O3 -mllvm -polly -c file.c
```
with a quick `file.c`?
