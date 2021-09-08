From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Wed, 08 Sep 2021 12:22:20 +0000
Message-ID: <82851.c915186422@nixpkgs.nixlore.dev>
In-Reply-To: <82851@nixpkgs.nixlore.dev>
References: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851#issuecomment-915186422
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the help text could be enough to avoid confusion, but then there is still the issue that `switch-to-configuration switch`'s exact behavior depends on the configured boot loader. 

The help text could state the assumptions, i.e., the target generation has been added to `/nix/var/nix/profiles/system`, and that would definitely be better than what we currently have. But then, if `switch-to-configuration` can only be reasonably used by taking care of that beforehand, why not do it in the activation script itself?
