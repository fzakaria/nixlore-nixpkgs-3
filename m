From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Fri, 10 Jul 2020 21:25:29 +0000
Message-ID: <79532.c656898253@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-656898253
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, this seems to impose predictable interface names in stage-1 even if the main OS has `predictableInterfaceNames = false`. This has just cause my server to fail to get the interface up in initrd because I expected `eth0` to exist. This should at least be mentioned in the release notes I think, it's really breaking
