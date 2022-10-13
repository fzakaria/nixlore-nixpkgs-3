From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-suspend.service doesn't support lib/systemd/system-sleep dropins
Date: Thu, 13 Oct 2022 22:09:10 +0000
Message-ID: <81136.c1278227805@nixpkgs.nixlore.dev>
In-Reply-To: <81136@nixpkgs.nixlore.dev>
References: <81136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81136#issuecomment-1278227805
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spikespaz if you yourself create the script in `/etc/systemd/system-sleep/` it'll work just fine. This issue is about *packages* that have included files at `/usr/lib/systemd/system-sleep` not working. I have the following in my `configuration.nix` and it works:

```nix
{
  environment.etc."systemd/system-sleep/post-hibernate-pkill-slock.sh".source =
    pkgs.writeShellScript "post-hibernate-pkill-slock.sh" ''
      if [ "$1-$SYSTEMD_SLEEP_ACTION" = "post-hibernate" ]; then
        ${pkgs.procps}/bin/pkill slock
      fi
    '';
}
```
