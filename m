From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Sat, 04 Apr 2020 19:32:34 +0000
Message-ID: <83247.c609078350@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-609078350
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right - I can reproduce the build failure on master… 

This probably means the revert of `rust-cbindgen` didn't fix it, and it has already been flaky before that (just eventually somehow succeeded somewhere and was in the binary cache).

I quickly checked, building master firefox [failed on hydra](https://hydra.nixos.org/build/115969945/nixlog/1) due to receiving a SIGKILL. I propose reverting the revert for now, and tracking this separately.
