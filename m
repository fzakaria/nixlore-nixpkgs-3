From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoupgrade fails on laptops with wi-fi
Date: Thu, 03 Jun 2021 18:00:31 +0000
Message-ID: <73945.c854070132@nixpkgs.nixlore.dev>
In-Reply-To: <73945@nixpkgs.nixlore.dev>
References: <73945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73945#issuecomment-854070132
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m having the same issue – every morning when I wake up my laptop, `nixos-upgrade.service` is run but fails before the network connection is established, so automatic upgrades are essentially not working.

I tried to understand the current behavior and how it might be improved. Currently, `systemd` runs the upgrade command only once and the retries are part of how Nix handles HTTP errors. In Nix 2.3.11, it looks like the number of tries is defined in [download.hh](https://github.com/NixOS/nix/blob/2.3.11/src/libstore/download.hh) but I think the option `download-attempts` is not exposed via `nix.conf`, at least it is not listed in the [stable documentation](https://nixos.org/manual/nix/stable/#sec-conf-file). In the current master, the number of tries is defined in [filetransfer.hh](https://github.com/NixOS/nix/blob/master/src/libstore/filetransfer.hh) and also appears in the [unstable documentation](https://nixos.org/manual/nix/unstable/command-ref/conf-file.html). So from what I understand, we should be able to work around the issue by setting `system.autoUpgrade.flags` to something like `[ "--option" "download-attempts" "10" ]` once Nix 2.4 is released.

The other option would be override `nixos-upgrade.service` similar to what is described [here](https://stackoverflow.com/questions/39284563/how-to-set-up-a-systemd-service-to-retry-5-times-on-a-cycle-of-30-seconds) to retry the `nixos-rebuild` command a few more times before giving up.

I think either option would probably make sense to be included by default, since I imagine there might be quite a few people for which establishing the WiFi connection takes a few seconds and `nixos-upgrade` always fails as a result.
