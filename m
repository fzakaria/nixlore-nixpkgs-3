From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: fix build
Date: Thu, 17 Dec 2026 04:06:57 +0000
Message-ID: <603137.c7794708685@nixpkgs.nixlore.dev>
In-Reply-To: <603137@nixpkgs.nixlore.dev>
References: <603137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603137#issuecomment-7794708685
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think dropping the ? { } default helps, since AFAIU callPackage will still fill it in if it's not explicitly set by the caller.

No, it does not help. But it's also pointless code to have around, as we'll never fall back to the default. Are you suggesting we should keep it?
