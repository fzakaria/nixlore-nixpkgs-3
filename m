From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd 'adjtime failed: Invalid argument'
Date: Thu, 29 Mar 2018 14:34:32 +0000
Message-ID: <31885.c377254994@nixpkgs.nixlore.dev>
In-Reply-To: <31885@nixpkgs.nixlore.dev>
References: <31885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31885#issuecomment-377254994
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked it up again and it seems that the fault lies in the module:
https://github.com/NixOS/nixpkgs/blob/8152db99d75e690b96e091b1b1a50f7325a30981/nixos/modules/services/networking/openntpd.nix#L74
`ExecStart = "${package}/sbin/ntpd -f ${cfgFile} -p ${pidFile} ${cfg.extraOptions}";`
It starts ntpd with a specific config file, but then once you tried to run `ntpd -s` as a user, it tries to read from `/etc/ntpd.conf: No such file or directory` and fails miserably.
I can fix it but I wonder if ntpd should be wrapped or if the module should just write the config in /etc as expected ?
