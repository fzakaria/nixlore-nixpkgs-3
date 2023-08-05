From: "digtail" <digtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Sat, 05 Aug 2023 11:00:56 +0000
Message-ID: <85336.c1666472432@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-1666472432
X-GitHub-Login: digtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keithy is correct - the option `services.syncthing.extraOptions.gui.password` takes a password, not a hash of the password. Syncthing will hash this value and store the hash in its config file. If this option is used, the syncthing password is stored in plain text in the nix store. This widely recognized as bad, because the nix store is world readable.

The solutions I see are to either write the password hash directly into the config file before syncthing gets started, or provide an option for a password file so the password can be managed outside the nix store.
