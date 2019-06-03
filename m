From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: build with cryptsetup support
Date: Mon, 03 Jun 2019 23:11:38 +0000
Message-ID: <62638.c498459183@nixpkgs.nixlore.dev>
In-Reply-To: <62638@nixpkgs.nixlore.dev>
References: <62638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62638#issuecomment-498459183
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not yet sure about the move of `udev` to aliases.nix - there's a lot of packages currently using `udev` (and hopefully only things from the `udev` and `libudev` targets) - do we want to have a separate package for just udev and libudev?

Do we want to change occurences of `{systemd}/bin/udevadm` or `{udev}/bin/udevadm` to `/run/current-system/systemd/bin/udevadm`?
