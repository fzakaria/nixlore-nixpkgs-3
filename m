From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Wed, 25 Mar 2020 00:28:09 +0000
Message-ID: <83247.c603573841@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-603573841
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As one data point, the last time we updated `rust-cbindgen` `nixpkgs-review` failed, but it succeeded if you just ran `nix-build` on all the packages:
https://github.com/NixOS/nixpkgs/pull/80243#issuecomment-599272720

My suspicion is that the combination of the simultaneous firefox latest + firefox ESR rebuilds is causing your nixpkgs-review failure @jonringer, and if you just build them individually prior to running review you'll be OK.
