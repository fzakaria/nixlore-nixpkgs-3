From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 05 Sep 2017 19:46:07 +0000
Message-ID: <26805.c327282889@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-327282889
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing locally, `glibcCross` for Aarch64 fails to build, I think because some simd context struct from the linux kernel headers isn't what it expects it to be (perhaps a `kernelArch` issue?). 
https://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk should have this soon.

Example build failures:
 - https://hydra.nixos.org/build/60096052/nixlog/1
 - https://hydra.nixos.org/build/60096083/nixlog/1
 - https://hydra.nixos.org/build/60096044/nixlog/2
