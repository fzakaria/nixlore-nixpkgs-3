From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule appears to fail to find a mod file, even when the go build/go install/go mod download works
Date: Fri, 20 Dec 2019 01:25:34 +0000
Message-ID: <75926.c567748060@nixpkgs.nixlore.dev>
In-Reply-To: <75926@nixpkgs.nixlore.dev>
References: <75926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75926#issuecomment-567748060
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the reason for this failure is because the `modSha256` was wrong. I updated the `modSha256` and the `nix-build` started to work again. Which is strange cause Nix never complained about `modSha256`. I don't think this `goBuildModule` is the most robust system, there seems to be impurities in it.

Anyway this is fixed now.
