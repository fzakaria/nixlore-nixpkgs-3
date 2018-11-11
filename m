From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sun, 11 Nov 2018 03:10:03 +0000
Message-ID: <49685.c437640012@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437640012
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I went ahead and switched your path corrections to use substituteInPlace.

Ok I thought `substituteInPlace` does the replacement only once instead on all occurences. The naming `substituteAll` is misleading where it should have been `substituteEnv`.

I will incorporate your changes except for the quoting.
As with the quoting, I don't think they are necessary (see e.g. https://github.com/NixOS/nixpkgs/blob/cf7e7127c56ab04efaf1459d09810735bae52ccd/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix).
