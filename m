From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: fix build
Date: Thu, 17 Dec 2026 02:13:12 +0000
Message-ID: <603137.c7792565695@nixpkgs.nixlore.dev>
In-Reply-To: <603137@nixpkgs.nixlore.dev>
References: <603137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603137#issuecomment-7792565695
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue as well. I don't think dropping the `? { }` default helps, since AFAIU `callPackage` will still fill it in if it's not explicitly set by the caller.
