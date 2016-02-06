From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Sat, 06 Feb 2016 13:30:05 +0000
Message-ID: <12759.c180765308@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-180765308
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the sizes aren't reasonable at all. A year ago `mesa_drivers + llvm` had ~60 + 50 MB, now it's ~180 + 70 MB, and after this PR it would get ~540 MB without runtime dependence on llvm (of size ~470 MB).

http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.mesa_drivers.x86_64-linux#tabs-charts
http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.llvm.x86_64-linux#tabs-charts
