From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add system.copySystemNixpkgs nixos option
Date: Wed, 12 Jul 2017 14:21:07 +0000
Message-ID: <27313.c314784309@nixpkgs.nixlore.dev>
In-Reply-To: <27313@nixpkgs.nixlore.dev>
References: <27313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27313#issuecomment-314784309
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh this is about copying the nixpkgs, not the configuration. So if you use `nixos-rebuild switch -I nixpkgs=/custom/nixpkgs`, it'll copy `/custom/nixpkgs`. One useful thing that this allows you to do is to make the system nixpkgs stick: whenever you update your system to a new nixpkgs, you can set `NIX_PATH` in a way that all future nix commands will use the same nixpkgs version. For copying the configuration, there is already `copySystemConfiguration` which only copies the `configuration.nix`. That could be improved, but is unrelated to this PR. Was the documentation I added for the option misleading, and if so, any idea how it could be improved?
