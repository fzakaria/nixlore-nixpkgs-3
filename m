From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway-beta module: prevents cli args from getting to sway
Date: Sat, 01 Dec 2018 06:38:40 +0000
Message-ID: <51303.c443404383@nixpkgs.nixlore.dev>
In-Reply-To: <51303@nixpkgs.nixlore.dev>
References: <51303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51303#issuecomment-443404383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No special thinking, I just don't know how to write it using `makeWrapper`. How to write `ifs` with it?
@bbigras change is wrong, because we don't need to run it via `dbus-launch` each time, only on the start, in the same manner there is no need to set environment every time. The proper way should be:
```nix
  swayWrapped = pkgs.writeShellScriptBin "sway" ''
    if [[ "$#" -ge 1 ]]; then
      exec sway"$@"
    else
      ${cfg.extraSessionCommands}
      exec ${pkgs.dbus.dbus-launch} --exit-with-session sway
    fi
  '';
```
