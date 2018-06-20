From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3: Allow disabling gnome-keyring
Date: Wed, 20 Jun 2018 12:41:22 +0000
Message-ID: <42293.c398734590@nixpkgs.nixlore.dev>
In-Reply-To: <42293@nixpkgs.nixlore.dev>
References: <42293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42293#issuecomment-398734590
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am actually not sure why some services use `mkDefault` and others not. Maybe it is a distinction between critical and optional services – for example, libsecret requires some keyring provider to be installed, so disabling GNOME Keyring might break your system, thus the need for explicit use of `mkForce`.

Unfortunately, Nix cannot really capture the package's dependencies on systemd services, which are global by nature.
