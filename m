From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Mon, 10 Feb 2020 17:48:28 +0000
Message-ID: <78994.c584246790@nixpkgs.nixlore.dev>
In-Reply-To: <78994@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#issuecomment-584246790
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce this with `nix-build . -A pkgsCross.aarch64-multiplatform.hello` and I don't have access to an aarch64 machine to perform a native build. Could you save the build directory after `nix-build -A hello --keep-failed` and attach it as a tar.gz to this issue? It may also be worth to check if this update is the cause by testing it on top of master (`git checkout master; git cherry-pick -n d48e99d9122119ce1741867b5a7ea682d134f713; nix-build . -A hello`).
