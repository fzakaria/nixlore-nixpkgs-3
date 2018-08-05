From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keeps suspending on unstable
Date: Sun, 05 Aug 2018 21:10:41 +0000
Message-ID: <42053.c410548268@nixpkgs.nixlore.dev>
In-Reply-To: <42053@nixpkgs.nixlore.dev>
References: <42053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-410548268
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, GDM would not see that because the `NIX_GSETTINGS_OVERRIDES_DIR` was being set as a part of xsession. Now, as a side effect of https://github.com/NixOS/nixpkgs/pull/43992, GDM should pick it up, though. (Apparently, it is not in `nixos-unstable` yet.)
