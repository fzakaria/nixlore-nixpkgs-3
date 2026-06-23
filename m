From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM: no way to define icon fallback
Date: Tue, 23 Jun 2026 17:23:25 +0000
Message-ID: <30694.c4781742103@nixpkgs.nixlore.dev>
In-Reply-To: <30694@nixpkgs.nixlore.dev>
References: <30694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30694#issuecomment-4781742103
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks resolved by packaging changes since 2017. The lightdm-gtk-greeter is now wrapped via wrapGAppsHook3 with hicolor-icon-theme as a buildInput, so the standard freedesktop hicolor fallback is on the greeter's XDG_DATA_DIRS and incomplete icon themes fall back automatically — no dedicated option needed.

Closing as stale/obsolete. If anyone still hits missing fallback icons on current nixpkgs, please open a fresh issue with a reproducer.
