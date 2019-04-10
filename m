From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Wed, 10 Apr 2019 12:26:11 +0000
Message-ID: <58962.c481669132@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-481669132
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the terminal: It looks like a non-absolute path is accepted. So you can replace `/usr/bin/xterm` with just `xterm`. `xterm` is a rather safe bet because it is installed by the xserver NixOS module.

For the plugin path: no obvious solution comes to my mind. Maybe patching the parsing of the configuration file to hardcode $out/lib/.... ?
