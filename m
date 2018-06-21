From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client and nextcloud-client prompt for password despite that the keyring is unlocked
Date: Thu, 21 Jun 2018 04:58:59 +0000
Message-ID: <38266.c398976407@nixpkgs.nixlore.dev>
In-Reply-To: <38266@nixpkgs.nixlore.dev>
References: <38266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38266#issuecomment-398976407
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will that ever work? If I understand it correctly, the option is only respected when the default value of `security.pam.services.<name?>.text` is used:

https://github.com/NixOS/nixpkgs/blob/cac9f088103828f2c24c42d7e8ef3530d49b1eb4/nixos/modules/security/pam.nix#L269

lightdm seems to override it:

https://github.com/NixOS/nixpkgs/blob/cac9f088103828f2c24c42d7e8ef3530d49b1eb4/nixos/modules/services/x11/display-managers/lightdm.nix#L230

Or is there some merge policy I am not aware of?
