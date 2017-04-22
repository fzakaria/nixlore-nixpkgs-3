From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot coerce a set to a string at nixos/modules/system/boot/systemd-lib.nix:65:8
Date: Sat, 22 Apr 2017 16:25:29 +0000
Message-ID: <23921.c296384485@nixpkgs.nixlore.dev>
In-Reply-To: <23921@nixpkgs.nixlore.dev>
References: <23921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23921#issuecomment-296384485
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this today when trying to override openvpn's `serviceConfig.Type`. Overriding `ExecStart` seemed to work though. As a workaround I had to `mkForce` on the entire `serviceConfig`.
