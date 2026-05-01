From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Background command gets appended to custom Xsession with no option to disable it
Date: Fri, 01 May 2026 01:32:49 +0000
Message-ID: <32548.c4357294831@nixpkgs.nixlore.dev>
In-Reply-To: <32548@nixpkgs.nixlore.dev>
References: <32548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32548#issuecomment-4357294831
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly mitigated: the `xsetroot` fallback to black is gone, so the injection in `nixos/modules/services/x11/desktop-managers/default.nix` is a no-op unless `~/.background-image` exists. Users wanting a full opt-out can set `bgSupport = true` on their session entry (same escape hatch KDE/GNOME use; see `needBGCond` on line 16). Closing as stale.
