From: "idoc1923" <idoc1923@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Sat, 19 Dec 2026 07:58:02 +0000
Message-ID: <538078.c7863497629@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-7863497629
X-GitHub-Login: idoc1923
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219075802.yEZa0CUVcAAIBXwbRpvLpCQJZBZXD1WjoT6BbMbKbvM@z>

I think that if the problem is in `systemd-tmpfiles-resetup.service` not running after running `nixos-rebuild switch`, it is because of its' service config.
https://github.com/NixOS/nixpkgs/blob/c07e0e3f01bc17f8be24dc6bb4a783472827aa70/nixos/modules/system/boot/systemd/tmpfiles.nix#L274-L275
The above lines mean that even if the service is re-run (i.e `systemctl start systemd-tmpfiles-resetup` is run after it was previously run by anything), it wouldn't *actually* re-run, and thus the required folders wouldn't be (re)created/modified on the system.
It would mean this issue isn't `nixos/nextcloud`'s responsibility, and the fix/responsibility should be upstream.
