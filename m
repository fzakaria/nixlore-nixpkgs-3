From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix build recipe
Date: Tue, 22 Aug 2017 12:07:05 +0000
Message-ID: <28007.c324006262@nixpkgs.nixlore.dev>
In-Reply-To: <28007@nixpkgs.nixlore.dev>
References: <28007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28007#issuecomment-324006262
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it seems that the `growpart` is patched before the wrapper is made. So it uses the unwrapped patched `growpart`.

But I agree that full Nix paths should be used in the package and then `sed`-ed out for the initrd.

A good way to test is to run `$ nix-build nixos/tests/ec2.nix -A boot-ec2-nixops`
