From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flacon 12.0.0 does not include sox utility
Date: Thu, 31 Dec 2026 09:27:58 +0000
Message-ID: <555522.c8250095447@nixpkgs.nixlore.dev>
In-Reply-To: <555522@nixpkgs.nixlore.dev>
References: <555522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555522#issuecomment-8250095447
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231092758.mMJ4OkvFJsmc2tID8ukOrkXhtWTtrCdw4OqSyTTCd9o@z>

flacon doesn't seem to update the program paths in `~/.config/flacon/flacon.conf` on a new startup once the file was already written. The flacon derivation prefixes those programs directly to flacon PATH, so if any of them are updated while the old ones were garbage-collected, the paths won't match anymore (flacon still stores the old `/nix/store/...` path for each program).

As a workaround, just delete `[Program]` block in the config file when the derivation changes, so flacon can record new paths to the file on the next start. It can also be done by opening Flacon, **Settings > Preferences > Program** and press **Rescan**.
