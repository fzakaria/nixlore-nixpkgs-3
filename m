From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome: Keyboard layout issues since 3.26
Date: Thu, 30 Nov 2017 10:46:55 +0000
Message-ID: <32195.c348152116@nixpkgs.nixlore.dev>
In-Reply-To: <32195@nixpkgs.nixlore.dev>
References: <32195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32195#issuecomment-348152116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using libinput for handling keyboard events (https://github.com/NixOS/nixpkgs/pull/31995) and it does not like `Option "XkbRules" "base"`. You can remove the whole Xorg configuration block in https://github.com/etu/nixconfig/blob/deabec5bfd7210a8b3d607a16ed4874dc60025aa/profiles/desktop-gnome.nix#L14-L26, the GSettings override should be sufficient for both GNOME session and GDM thanks to #31683.
