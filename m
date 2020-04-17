From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 22:45:50 +0000
Message-ID: <85334.c615495925@nixpkgs.nixlore.dev>
In-Reply-To: <85334@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#issuecomment-615495925
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently not using sway, still on X :-)

Reading up on https://wiki.archlinux.org/index.php/Systemd/User#Environment_variables, I'd assume this might be some sort of racyness, `nextcloud-client.service` starting before the environment was imported. Could it be `systemctl --user import-environment` forks into the background? Does `systemctl --user --wait import-environment` work?

I don't really understand why it works in my X setup - `network-manager-applet.service` starts, so I assume something sets `DISPLAY`… In my case, it might be the login manager setting this even before invoking the systemd user session…
