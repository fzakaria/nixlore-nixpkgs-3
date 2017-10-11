From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Wed, 11 Oct 2017 20:40:56 +0000
Message-ID: <29981.c335941518@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-335941518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you set `$sourceRoot` in your project, that's why. you have to copy the cargo file to the correct subdirectory. Just insert `find`, `ls -la` or build the project with `nix-build -k` and look at the failed build directory find out what is missing and also check if each directory is readable/executable. I also suspect that `cargoUpdateHook` would also work if you copy it to the right directory.
