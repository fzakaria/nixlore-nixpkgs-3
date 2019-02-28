From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Thu, 28 Feb 2019 18:40:49 +0000
Message-ID: <55367.c468387820@nixpkgs.nixlore.dev>
In-Reply-To: <55367@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#issuecomment-468387820
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing binaries into `usr/bin` and `usr/sbin` isn't very Nix-y, and won't appear on PATH properly.

Consider using `install_flat` as I did when packaging this: https://github.com/dtzWill/nur-packages/blob/d471d48956c51f4b31f7229baf8a3896c1fbaa11/pkgs/toybox/default.nix .
