From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS GCE: hanging dev-mapper-foo.device for luks encrypted volumes
Date: Wed, 15 May 2019 04:04:00 +0000
Message-ID: <42165.c492494903@nixpkgs.nixlore.dev>
In-Reply-To: <42165@nixpkgs.nixlore.dev>
References: <42165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42165#issuecomment-492494903
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got back to investigating this issue, I don't think it should be in the nixpkgs issue tracker after all.
It turns out that with 18.03 and even 18.09 I think, the `systemd-udevd.service` unit gets updated (presumably due to the existence of one of the Google packages in `services.udev.packages` + image created with a revision < latest in the channel) which makes it stop and then restart during the activation. On the other hand, NixOps has a `cryptsetup-<device>` unit created for each encrypted device, that unit happens to start while the `systemd-udev` service is being restarted, so in some cases the udev event gets lost when there is no udev daemon to pick it up.
The workaround that seems to work is to add a `wants/after` `"systemd-udevd.service"` for the cryptsetup units, it probably makes sense to add that to NixOps auto-luks.nix config.
