From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 17:05:05 +0000
Message-ID: <67613.c525834785@nixpkgs.nixlore.dev>
In-Reply-To: <67613@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613#issuecomment-525834785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Though I'm wondering this, does the shebang get corrected before it gets embedded?
> > If not that would introduce an impurity relying on python being in the environment.
> 
> I don't think the shebang is in any way relevant, since the file is never unpacked on disc for a shell to consume. It is directly called by the embedded interpreter.

Ahh, I guess it's used as a module 
* https://github.com/Yubico/yubikey-manager-qt/blob/00f11afa3b882e7568a286cd93a79352312b13ad/ykman-gui/qml/YubiKey.qml#L73
