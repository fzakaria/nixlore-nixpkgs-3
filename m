From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.keymap.*: increase timeouts
Date: Sun, 26 Nov 2017 19:01:11 +0000
Message-ID: <32020.c347030245@nixpkgs.nixlore.dev>
In-Reply-To: <32020@nixpkgs.nixlore.dev>
References: <32020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32020#issuecomment-347030245
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, fell asleep, but the real issue is 410f0f0db213e3d99119208e3497002caf1f9ade I think (because IMHO needing to set `xterm.enable` to `false` **and** the default `desktopManager` really shouldn't be necessary), because the tests set `desktopManager.default` to `none` but this commit causes it to use `xterm` despite of this, which is why we get an additional `xterm` window.
