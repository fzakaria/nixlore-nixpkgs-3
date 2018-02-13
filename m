From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assertion failed in sublime/default.nix
Date: Tue, 13 Feb 2018 13:14:39 +0000
Message-ID: <34832.c365263080@nixpkgs.nixlore.dev>
In-Reply-To: <34832@nixpkgs.nixlore.dev>
References: <34832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34832#issuecomment-365263080
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assert failing is that your system is not linux: the package only handle the linux binaries currently.
I'm not sure why this is implemented using an assert instead of setting `meta.platforms = platforms.linux`, that would give you a comprehensible error.
Anyway you could try to edit the package but I'd say the depedencies for darwin are quite different from linux so it could be complicated.
