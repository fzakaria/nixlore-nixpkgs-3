From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: enable overriding configuration.nix
Date: Thu, 08 Aug 2019 13:44:14 +0000
Message-ID: <66327.c519524035@nixpkgs.nixlore.dev>
In-Reply-To: <66327@nixpkgs.nixlore.dev>
References: <66327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66327#issuecomment-519524035
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the problem with `system.nixos-generate-config.configuration` is that it's very tightly coupled with the implementation details of `nixos-generate-config`. Thus it exposes variable names like `$bootLoaderConfig` and requires `nixos-generate-config` to be written in Perl. So the existence of this option would make future changes to `nixos-generate-config` much harder.
