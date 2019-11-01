From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Fri, 01 Nov 2019 21:50:25 +0000
Message-ID: <62042.c548963024@nixpkgs.nixlore.dev>
In-Reply-To: <62042@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#issuecomment-548963024
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am importing it manually

> one has to pass `--architecture arm64` to `import-image`,

Are you using `nixos/maintainers/scripts/ec2/create-amis.sh`? It should [handle this][--architecture] for you. It's not the best interface, but you can modify the top of script to configure your bucket and regions in order to run it locally.

I've created an aarch64 ami with create-amis.sh and successfully booted an a1.medium on it. If this is still failing for you, can you share more details so I can try to reproduce it?

[--architecture]: https://github.com/NixOS/nixpkgs/blob/2901593a1ed33211493e191974a7c21fd144c174/nixos/maintainers/scripts/ec2/create-amis.sh#L234
