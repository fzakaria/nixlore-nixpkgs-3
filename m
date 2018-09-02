From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Sun, 02 Sep 2018 12:35:32 +0000
Message-ID: <45935.c417927787@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-417927787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that comes to mind is `gtk-update-icon-cache` in system-path module:

https://github.com/NixOS/nixpkgs/blob/8c172c4426529d245a65b55da2997ab2aca9d331/nixos/modules/config/system-path.nix#L140-L142

Try `nix-env -iA gtk3`. (Though, I do not have it installed in user profile and icons still works for me.)
