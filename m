From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn can not start nixos-on-nixos
Date: Tue, 03 Mar 2026 13:19:47 +0000
Message-ID: <40367.c3991046929@nixpkgs.nixlore.dev>
In-Reply-To: <40367@nixpkgs.nixlore.dev>
References: <40367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40367#issuecomment-3991046929
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue because I tried to run NixOS inside a systemd-nspawn container, looked at the source and you can do set the `SYSTEMD_NSPAWN_CHECK_OS_RELEASE=false` env flag to bypass this os-release check. It seems it fails because it tries to read the os-release file relative to the machine directory which fails because it symlinks to `/nix/store` which is outside of `/var/lib/machines/<name>`

See: https://github.com/systemd/systemd/blob/950eabc7914fd2bb8705ca420415e117afedc8cb/src/nspawn/nspawn.c#L6346-L6359

I ended up doing `Boot = false` and `Parameters = "/nix/var/nix/profiles/system/init"` like suggested here!
