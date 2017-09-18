From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create efi boot entry - No space left on device
Date: Mon, 18 Sep 2017 09:56:06 +0000
Message-ID: <27821.c330174962@nixpkgs.nixlore.dev>
In-Reply-To: <27821@nixpkgs.nixlore.dev>
References: <27821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27821#issuecomment-330174962
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I've been running into this problem for some time, and I also think this is a firmware problem. The workaround for me was to run this command whenever I receive the "no space left on device" error:

`rm /sys/firmware/efi/efivars/dump-*`

If you then try again `nixos-install` (or `nixos-rebuild switch`) it should work fine.
