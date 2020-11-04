From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS ARM A1 instances
Date: Wed, 04 Nov 2020 03:11:26 +0000
Message-ID: <52779.c721487371@nixpkgs.nixlore.dev>
In-Reply-To: <52779@nixpkgs.nixlore.dev>
References: <52779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52779#issuecomment-721487371
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm missing something, but it appears it's not possible to use `aws ec2 import-image --architecture arm64` directly. It complains with `Parameter architecture=arm64 has an invalid format`, despite the manpage saying it should work. Instead, import-snapshot + register-image is what you want.

@kirelagin has also run into this, see https://github.com/NixOS/nixpkgs/pull/62042#issuecomment-546388152. I only just noticed that he was talking about `import-image`. The script in nixpkgs uses `import-snapshot` + `register-image`.

> I'm not sure if the code that pushes the existing x86 images is public somewhere. I'd be happy to take a look, at least.


The script lives in nixpkgs at [nixos/maintainers/scripts/ec2/create-amis.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/ec2/create-amis.sh).
