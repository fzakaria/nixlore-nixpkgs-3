From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: restart changed socket units
Date: Fri, 29 Nov 2019 13:05:17 +0000
Message-ID: <73871.c559783752@nixpkgs.nixlore.dev>
In-Reply-To: <73871@nixpkgs.nixlore.dev>
References: <73871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73871#issuecomment-559783752
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this causes severe regressions by restarting systemd services that should not be restarted, e.g. `dbus.service` (I assume due to `Requires=dbus.socket`). This does e.g. crash Sway (and probably other graphical sessions as well) after `nixos-rebuild switch`.

See #74626 for more details.
