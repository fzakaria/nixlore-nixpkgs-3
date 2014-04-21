From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild infinite recursion
Date: Mon, 21 Apr 2014 12:54:54 +0000
Message-ID: <2340.c40933382@nixpkgs.nixlore.dev>
In-Reply-To: <2340@nixpkgs.nixlore.dev>
References: <2340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2340#issuecomment-40933382
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in how assertions are implemented: https://github.com/NixOS/nixpkgs/blob/ad80532881119b642d63c7d126e46f4e26cdb0be/nixos/modules/misc/assertions.nix#L44-L48 Will look into a fix. Essentially this makes all config values brought into assertions a dependency of systemPackages, which itself is a dependency of system.path.
