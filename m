From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Mon, 07 Nov 2016 13:52:46 +0000
Message-ID: <20197.c258840566@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-258840566
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it can only be tested for the whole system. Can i tell configuration.nix to use it or change a channel setting?

Yes, you need to test your whole system. You can pass the remote tarball as an option to `nixos-rebuild` like this:

```
nixos-rebuild -I nixpkgs=https://api.github.com/repos/ttuegel/Nixpkgs/tarball/344723265455f8290fb9e7e7fd65668a1e78970e ...
```
