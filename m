From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount points are not created automatically on `nixos-rebuild switch`
Date: Tue, 12 May 2020 16:00:09 +0000
Message-ID: <87291.c627435868@nixpkgs.nixlore.dev>
In-Reply-To: <87291@nixpkgs.nixlore.dev>
References: <87291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87291#issuecomment-627435868
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried adding another (fictitious) one and it does not show in `systemctl list-units --all`. However, removing it from `configuration.nix` and rebuilding produces `stopping the following units: mnt-taos-blah.mount`. Further investigation shows that it is present in `systemctl list-unit-files`. Indeed it seems that the file was created in `/run/systemd/generator`. That's fantastic, thank you very much for explaining it to me. I'll open a documentation PR later today.
