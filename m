From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: generate updateMicrocode
Date: Mon, 25 Dec 2017 14:46:00 +0000
Message-ID: <33018.c353873733@nixpkgs.nixlore.dev>
In-Reply-To: <33018@nixpkgs.nixlore.dev>
References: <33018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33018#issuecomment-353873733
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course setting it to true (actually to `lib.mkDefault true`), mentioning it would have no effect.

First, `nixos-generate-config` already pulls in literal unfree code, e.g. Wi-Fi drivers on MacBook Air 6,x, not even redistributable.

Second, non-free code is already running on Intel processors, I don't see any difference whether it's flashed or not (I know this is controversial).

Third, for purposes of Nixpkgs, `licenses.unfreeRedistributableFirmware` is free.

And of course the kernel contains a whole lot of firmware blobs.
