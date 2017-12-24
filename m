From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: get keyboard layout(s) from xkb
Date: Sun, 24 Dec 2017 00:36:46 +0000
Message-ID: <33022.c353757278@nixpkgs.nixlore.dev>
In-Reply-To: <33022@nixpkgs.nixlore.dev>
References: <33022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33022#issuecomment-353757278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure GNOME 3 defaulting to US layout was a bug caused by missing xkb configuration file which was fixed in https://github.com/NixOS/nixpkgs/pull/32203.

The schemas already use `[]` as the [default value](https://github.com/GNOME/gsettings-desktop-schemas/blob/77021477f85d8c31f5ac7da93dc5633b75e9b137/schemas/org.gnome.desktop.input-sources.gschema.xml.in#L17), so overriding the option will definitely have no effect.
