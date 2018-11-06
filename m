From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: hardcoded gui settings in unit file
Date: Tue, 06 Nov 2018 20:24:57 +0000
Message-ID: <49805.c436396017@nixpkgs.nixlore.dev>
In-Reply-To: <49805@nixpkgs.nixlore.dev>
References: <49805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49805#issuecomment-436396017
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to configure my services via `configuration.nix` I don't have a nice and easy way to change `config.xml` via configuration.nix so I add this parameter. 

You problem is easy to fix `guiAddress = "0.0.0.0:8384"` 

Maybe it is a good idea to set the type to `nullOr string` and set the default to `null` and use `optionalString` to set the `gui-address` parameter. This way it is backwards compatible. Sorry I did not do it this way.
