From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Wed, 25 Jan 2023 14:46:19 +0000
Message-ID: <62832.c1403733720@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-1403733720
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be made much simpler if `nixos-rebuild` would start from `configuration.nix` and that file would need to import whatever it wants to import, typically `nixpkgs` somewhere? I mean, running `nixos-rebuild switch` would read `/etc/nixos/configuration.nix` and that file would need to import, for instance, `nixpkgs`. This would make it trivial to use whatever `nixpkgs`. I don't actually understand why it isn't like this, but there's probably a very good reason why. I'd like to understand that.
