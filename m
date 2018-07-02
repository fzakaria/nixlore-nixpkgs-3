From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Mon, 02 Jul 2018 22:11:43 +0000
Message-ID: <42864.c401953473@nixpkgs.nixlore.dev>
In-Reply-To: <42864@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864#issuecomment-401953473
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is not specific to Wireshark, it is common to all Qt packages: you need `${qt5.qtbase}/bin` (or the directory where it is installed, e.g. `/run/current-system/sw/bin` or `~/.nix-profile/bin`) in your `PATH` for Qt to find its plugins. Does `nix-shell -p qt5.qtbase wireshark` work?
