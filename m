From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Tue, 15 Oct 2019 15:53:51 +0000
Message-ID: <18962.c542282077@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-542282077
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> networking.interfaces."ens*".useDHCP = true;

already tried that, it fails at boot, thus adding 1:30m

I have working wildcards at `systemd.network.networks.<name>.matchConfig.Name` (`*`) as well as `networking.nat.internalInterfaces` (`+`)

Awesome idea with matching on the USB driver, though. I'll try that.
