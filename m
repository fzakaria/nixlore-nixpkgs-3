From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Tue, 27 Dec 2016 04:37:50 +0000
Message-ID: <21403.c269268690@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-269268690
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc: This can't cause data loss, because it's not going to be part of `nixos-rebuild` - at least not in the first place. If we want to make it available later for `nixos-rebuild`, I'd really make sure it's only used if you do something like `nixos-rebuild --yes-i-want-to-change-partitioning ...` or something like that.

But as said, for now, this is only for `nixos-install`.
