From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restore linuxManualConfig as linux/kernel/manual-config.nix
Date: Tue, 20 Feb 2018 00:22:23 +0000
Message-ID: <35094.c366833122@nixpkgs.nixlore.dev>
In-Reply-To: <35094@nixpkgs.nixlore.dev>
References: <35094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35094#issuecomment-366833122
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed - otherwise the existing `linuxPackages_custom` no longer works:

https://github.com/NixOS/nixpkgs/blob/bd7d5b365799a145717d31122ebfd24b51fea117/pkgs/top-level/all-packages.nix#L13292-L13296

Note that it expects to be able to pass `configfile` directly, which is only possible with `linux/kernel/manual-config.nix`.

I'll merge this, as it does appear to be a minor oversight.
