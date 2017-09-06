From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Wed, 06 Sep 2017 21:49:53 +0000
Message-ID: <28987.c327622025@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327622025
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to remove nscd as part of `nss-lookup.target` and `nss-user-lookup.target` - https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/system/nscd.nix#L52 - and start it later in the boot process? As I understand it it's supposed to be a cache which shouldn't be required for either of those unless nscd provides some unique functionality beyond just caching.
