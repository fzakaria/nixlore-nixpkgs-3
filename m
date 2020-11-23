From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Mon, 23 Nov 2020 13:32:37 +0000
Message-ID: <50300.c732164183@nixpkgs.nixlore.dev>
In-Reply-To: <50300@nixpkgs.nixlore.dev>
References: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300#issuecomment-732164183
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, custom profiles are another beast.

Is `/run/systemd/system-shutdown` a thing? In that case, `switch-to-configuration boot` could drop a script doing a kexec there…

Edit: It's not, but can be solved as part of https://github.com/NixOS/nixpkgs/issues/80038 in https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0016-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch.
