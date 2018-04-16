From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass does not taltk to firefox 57
Date: Mon, 16 Apr 2018 10:33:57 +0000
Message-ID: <33748.c381555422@nixpkgs.nixlore.dev>
In-Reply-To: <33748@nixpkgs.nixlore.dev>
References: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-381555422
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I look in the browserpass source, I found this function: https://github.com/dannyvankooten/browserpass/blob/4ca5c7c0d557f4aece063da54683eb04436d59be/browserpass.go#L135-L155

Which seems to be the one that failed. It's purpose seems to be to find a gpg binary. But it fails since it's not in your environment.

If I look in our package for browserpass https://github.com/NixOS/nixpkgs/blob/fbac1cbc06568380b538e81546e9d3b1715cab14/pkgs/tools/security/browserpass/default.nix -- I don't see that we patch the path to the gpg binary, which means that it must exist in the system environment for browserpass to find it.

A temporary fix for you would be to add `gnupg` to your system packages.

But in reality browserpass should be patched with our path to gpg.
