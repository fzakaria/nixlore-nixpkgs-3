From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update FOSS EDA tools again
Date: Tue, 20 Aug 2019 13:56:42 +0000
Message-ID: <67022.c523026897@nixpkgs.nixlore.dev>
In-Reply-To: <67022@nixpkgs.nixlore.dev>
References: <67022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67022#issuecomment-523026897
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trellis builds just fine on Darwin, but I'm afraid `icestorm` does not: it requires `libftdi`, which does not build on Darwin at the moment. However, I think simply tweaking the `meta` of `libftdi` alone might be enough to succeed, since `libusb` already works anyway. (The reasoning it's not enabled was likely the same I made with IceStorm/Trellis/Yosys -- I simply conservatively scoped them to Linux-only, since until very recently I did not have a Darwin machine available.)
