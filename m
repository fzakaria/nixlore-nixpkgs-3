From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Sat, 28 Oct 2017 13:20:39 +0000
Message-ID: <21439.c340190431@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-340190431
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea why getty@tty1.service and gdm are conflicting.

That "conflicts" line was added in b73e3b6095e5d8d952682d4b868e9ac7f633f0c2 ("GNOME: 3.22 -> 3.24") at the end of august. One month later, just before NixOS 17.09 release, another related fix was added: 48465ae259445b9a94ec02a47b37cc3e19fcb7fe ("Revert "kbd service: use /dev/tty1 for systemd-vconsole-setup").

@jnugh: Will you submit a PR to remove the ```systemd.services.display-manager.conflicts = [ "getty@tty1.service" ];``` line?
