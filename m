From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Mon, 18 May 2020 14:00:38 +0000
Message-ID: <87887.c630202411@nixpkgs.nixlore.dev>
In-Reply-To: <87887@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#issuecomment-630202411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`prePatch` is fine.

Regarding the `zxing-cpp`, a compromise would be to introduce it to nixpkgs but not to `all-packages.nix`, only put it to the otpgen directory. Example:

https://github.com/NixOS/nixpkgs/blob/39d2c57b7d0853afa5eaa916b34789769f4312a8/pkgs/applications/blockchains/zcash/default.nix#L4

Of course, it would be best if the project did not use unmaintained libraries. I would suggest https://github.com/mchehab/zbar as an alternative that is maintained and has a Qt widget.
