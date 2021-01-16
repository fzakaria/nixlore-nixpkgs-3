From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Sat, 16 Jan 2021 20:17:03 +0000
Message-ID: <67113.c761626042@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-761626042
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>try intel_pstate=passive and intel_pstate=no_hwp and maybe intel_pstate=disable

does not solve the issue. governor was _performance_ already

I noticed that when i set the Turbo Boost to 5.2 GHz in the BIOS, the freq. in nixos is 4.1 GHz, so also more than 4. But NixOS seem to loose 1 GHz. I guess we would have to find the difference between our kernel and the one from e.g. Ubuntu. All our kernels must have some setting enabled that leads to performance loss.
