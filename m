From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Thu, 24 Dec 2015 14:06:03 +0000
Message-ID: <11915.c167116475@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-167116475
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ultimate good state for Nix would be that we build all this stuff ourselves, including `libnative-platform.so`, and as such, the .so would point at the full and correct nix store paths of its dependencies and not need any `LD_LIBRARY_PATH`. For example, `libnative-platform` appears to come from https://github.com/adammurdoch/native-platform, which we could easily just wrap and build ourselves, thus discarding the one that is bundled with gradle.

`patchelf` can edit the pre-existing .so file in place to adjust the dependency paths to paths we want it to have.
