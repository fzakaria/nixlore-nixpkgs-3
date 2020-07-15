From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix directory creation
Date: Wed, 15 Jul 2020 22:49:19 +0000
Message-ID: <81104.c659054139@nixpkgs.nixlore.dev>
In-Reply-To: <81104@nixpkgs.nixlore.dev>
References: <81104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81104#issuecomment-659054139
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After switching to unstable (from 20.03) I get the following error, which I believe is caused by this change.

    Jul 16 00:24:29 monster vds9x2b7c6msbm5fqwsr2w3c86xcllig-transmission-pre-start[8217]: + cp -f /nix/store/cyqf105jqpjwp1944fbghzbk4qimkr2s-settings.json /data/downloads/transmission/config/settings.json
    Jul 16 00:24:29 monster vds9x2b7c6msbm5fqwsr2w3c86xcllig-transmission-pre-start[8218]: cp: cannot create regular file '/data/downloads/transmission/config/settings.json': No such file or directory
    Jul 16 00:24:29 monster systemd[1]: transmission.service: Control process exited, code=exited, status=1/FAILURE
    Jul 16 00:24:29 monster systemd[1]: transmission.service: Failed with result 'exit-code'.
    Jul 16 00:24:29 monster systemd[1]: Failed to start Transmission BitTorrent Service.

I have `services.transmission.enable = true;` and `services.transmission.home = "/data/downloads/transmission";` The directory `/data/downloads/transmission` is created with the correct permissions but is empty.

If I unset `services.transmission.home` everything works.
