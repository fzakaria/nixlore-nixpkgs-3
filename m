From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xautolock service failed to execute locker
Date: Wed, 31 Jan 2018 19:55:01 +0000
Message-ID: <34371.c362051131@nixpkgs.nixlore.dev>
In-Reply-To: <34371@nixpkgs.nixlore.dev>
References: <34371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34371#issuecomment-362051131
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of two solutions:
1. add a `lockerPackage` option, we use this to add the package to `xautolock.path` so relative paths will work.
2. add a check for "binary is in PATH" or "absolute path exists" and warn the user in case it results in "command not found". Like it's [done](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix#L82) for udev.

What do you think?
