From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: Make it possible to disable running resolvconf in an activation script.
Date: Sun, 05 Jul 2015 18:41:22 +0000
Message-ID: <8606.c118649551@nixpkgs.nixlore.dev>
In-Reply-To: <8606@nixpkgs.nixlore.dev>
References: <8606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8606#issuecomment-118649551
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on this, `resolvconf` is the standard mechanism on NixOS for managing `resolv.conf` and I think it makes things unnecessarily complicated to have multiple mechanisms for that. If you have your own resolv.conf data, you can just run something like `resolvconf -m 0 -a host < bla`.
