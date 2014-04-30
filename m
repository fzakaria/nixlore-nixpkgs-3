From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager cannot save settings anymore
Date: Wed, 30 Apr 2014 07:42:52 +0000
Message-ID: <2448.c41768927@nixpkgs.nixlore.dev>
In-Reply-To: <2448@nixpkgs.nixlore.dev>
References: <2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2448#issuecomment-41768927
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(It's $GSETTINGS_SCHEMAS_PATH).
Ah that's why I haven't fixed it, I'm not able to reproduce it. It's because I'm using gnome3 which installs dconf.
Installing gnome3.dconf in systemPackages means the dbus service is automatically started.
This can't be fixed at nix level because a package can't depend on a service, sorry. You must install gnome3.dconf such that the dbus service can be found for being activated. systemPackages = [ gnome3.dconf ] is enough in nixos.
