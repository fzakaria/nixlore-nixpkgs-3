From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-image-aarch64 shouldn't import profiles/installation-device.nix
Date: Thu, 20 Jun 2019 19:37:26 +0000
Message-ID: <63576.c504155240@nixpkgs.nixlore.dev>
In-Reply-To: <63576@nixpkgs.nixlore.dev>
References: <63576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63576#issuecomment-504155240
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea here is that a `nixos-rebuild switch` using that `/etc/nixos/configuration.nix` would be identical from the first generation, since it's expected that a system is installed in-place.

The end-user *should* `nixos-generate-config` as one would from the installation media.

Though, I guess that shipping *no configuration* might be better in that optic; would not make it likely that users consider that line as being needed for their system to work.

Probably, also, the motd should better explain that `sshd` is already installed, merely disabled by default. That would be an improvement for the installer iso too.

Thoughts?
