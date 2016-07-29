From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS and changing nameservers in configuration.nix
Date: Fri, 29 Jul 2016 03:44:16 +0000
Message-ID: <6830.c236087643@nixpkgs.nixlore.dev>
In-Reply-To: <6830@nixpkgs.nixlore.dev>
References: <6830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6830#issuecomment-236087643
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No changes, nope. I talked with @edolstra a bit at NixCon about this issue and he said a likely solution would have to do special handling for settings like this that affect everything else. So `nixos-rebuild switch` would have to manually extract out the core network settings from your configuration, manually apply it, then run the rest of the build. Unfortunately that breaks the atomicity of the update, so I'm still not sure how to do it sensibly.

Open to ideas!
