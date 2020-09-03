From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 03 Sep 2020 07:47:25 +0000
Message-ID: <63720.c686318337@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-686318337
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, native builds for the same seem to work fine.

A tip for people struggling with long build times on Raspberry Pi: I tried building a bunch of packages on AWS Graviton, an AArch64 instance type (tried with the the type a1.xlarge: 4 cores, 8GB of RAM), and it was cheap and painless. There is an available Nix image in the community images: `NixOS-20.03.2351.f8248ab6d9e-aarch64-linux`. `nix-copy-closure` makes it easy to deploy the result :)
