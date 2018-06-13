From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: allow overriding the package
Date: Wed, 13 Jun 2018 11:23:42 +0000
Message-ID: <41909.c396903887@nixpkgs.nixlore.dev>
In-Reply-To: <41909@nixpkgs.nixlore.dev>
References: <41909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41909#issuecomment-396903887
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to read your configuration variable here for it to take any effect at all: https://github.com/NixOS/nixpkgs/pull/41909/files#diff-8f19529453146fe355d1c5289a69569cL115

And the following as well: https://github.com/NixOS/nixpkgs/pull/41909/files#diff-8f19529453146fe355d1c5289a69569cR64

All mentions of `pkgs.nexus` should probably be changed to `cfg.package` (except for the default value in the config that you added) for it to be consistent.
