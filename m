From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brightnessctl: Add systemd support
Date: Sun, 09 Feb 2020 23:15:18 +0000
Message-ID: <79663.c583906027@nixpkgs.nixlore.dev>
In-Reply-To: <79663@nixpkgs.nixlore.dev>
References: <79663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79663#issuecomment-583906027
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos quickly skimming through `brightnessctl.c`, building with systemd support will change the method that's used to write from writing to the file enabled access for via the udev rule to `logind_set_brightness` instead.

I don't really see the point adding the `udev` files as well. The `services.udev.package` mechanism only works with systemd in NixOS, so we can assume logind to be installed as well.

The NixOS module is only adding it brightnessctl to `environment.systemPackages` and to `services.udev.package`.

As the latter isn't needed anymore, I don't see much value in keeping the module - We could just notify users they only need to add the package, as logind takes care of permissions.
