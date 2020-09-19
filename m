From: "Skyfold" <Skyfold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Sat, 19 Sep 2020 04:28:21 +0000
Message-ID: <3542.c695162502@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-695162502
X-GitHub-Login: Skyfold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fourdragons @jgeerds To remove all but the most recent grub boot entry run: `sudo nix-env --delete-generations old --profile /nix/var/nix/profiles/system` followed by `sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch`.

You do not need to use `nixos-rebuild` or manually remove grub boot entries. Nixos updates the grub boot entry when running `switch-to-configuration switch` or `switch-to-configuration boot` to only the live profiles. So, if you first run `sudo nix-env --delete-generations old --profile /nix/var/nix/profiles/system` to remove all but the newest system garbage collection roots followed by `sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch` which reloads the system configuration you are already on, your `grub.cfg` will only have one entry in it and you have not had to change your system configuration or reboot the box. If you want to then garbage collect the old profiles you can run `nix-store --gc`.
