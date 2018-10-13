From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.0.1 -> 3.1.0
Date: Sat, 13 Oct 2018 15:37:20 +0000
Message-ID: <48314.c429551411@nixpkgs.nixlore.dev>
In-Reply-To: <48314@nixpkgs.nixlore.dev>
References: <48314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48314#issuecomment-429551411
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. ofBorg reports a failure on aarch64. Apparently this [didn't work before either](https://hydra.nixos.org/job/nixos/release-18.09-aarch64/nixpkgs.sonic-pi.aarch64-linux) because of a [dependency failure](https://hydra.nixos.org/job/nixos/release-18.09-aarch64/nixpkgs.supercollider.aarch64-linux), so its not necessary to fix it. But you should correct the `platforms` list of `supercollider` to `platforms = [ "x686-linux" "x86_64-linux" ]`, since it doesn't work on aarch64 and never has. Then ofBorg should be happy too.
