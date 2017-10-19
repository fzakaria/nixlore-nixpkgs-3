From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Thu, 19 Oct 2017 22:07:02 +0000
Message-ID: <29873.c338051572@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-338051572
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further inspection, there's an attribute `packages` in `services.dbus` that controls the files that end up in that directory.  It looks like the strongswan derivation already puts that file in the right place.  You could try adding `services.dbus.packages = [ pkgs.strongswan ];` to your configuration?
