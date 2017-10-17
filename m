From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Tue, 17 Oct 2017 13:45:59 +0000
Message-ID: <30493.c337236445@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-337236445
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to work if all you do is `nix-build -A sway` and run `result/bin/sway`. I'm not exactly sure why. But if you add sway and xwayland to `environment.systemPackages` and run `nixos-rebuild -I nixpkgs=/path/to/nixpkgs` and then stop X11 and run `sway` as a user, you should have the sway background show up. hitting `super+enter` will give you a terminal. You can also switch workspaces using `super+#` (where # is the workspace you want). The sway bar doesn't seem to work with the default config on 0.14.0. Works great with 0.15-rc2 though, so maybe we just wait until that releases.
