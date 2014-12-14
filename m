From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME 3.14
Date: Sun, 14 Dec 2014 16:19:46 +0000
Message-ID: <5308.c66918319@nixpkgs.nixlore.dev>
In-Reply-To: <5308@nixpkgs.nixlore.dev>
References: <5308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5308#issuecomment-66918319
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the cyclic dependency of networkmanagerapplet to networkmanager_openvpn etc. I don't think those /etc/NetworkManager files are needed since they are symlinked from the nixos module.

This way I was able to update all the nm modules to 0.9.10.0. But still all the vbox interfaces are listed in the applet :( Relevant bug: https://bugzilla.gnome.org/show_bug.cgi?id=705197 @iElectric
