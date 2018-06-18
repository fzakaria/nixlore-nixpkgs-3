From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages fail with ghcjs-ng because it can't write to /nix/store
Date: Mon, 18 Jun 2018 03:43:28 +0000
Message-ID: <42070.c397934638@nixpkgs.nixlore.dev>
In-Reply-To: <42070@nixpkgs.nixlore.dev>
References: <42070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42070#issuecomment-397934638
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the root cause of this problem is that the libraries like `time, base, pretty`, etc are being installed in `libexec` but the extra packages added by `ghcWithPackages` are being installed in `lib` and the `package.conf.d` is only looking in one of those locations. I have a work-around hack which I will post when I get a chance.
