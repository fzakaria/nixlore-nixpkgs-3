From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.shellAliases not honored for `ls`
Date: Tue, 06 Mar 2018 16:32:30 +0000
Message-ID: <36282.c370841835@nixpkgs.nixlore.dev>
In-Reply-To: <36282@nixpkgs.nixlore.dev>
References: <36282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36282#issuecomment-370841835
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `shellAliases` are defined as `attrs`

https://github.com/NixOS/nixpkgs/blob/7e40287d00e39bed522c59da805d20c298699411/nixos/modules/programs/bash/bash.nix#L64

And merge function for `attrs` type replaces configuration attributes with default:

https://github.com/NixOS/nixpkgs/blob/7e40287d00e39bed522c59da805d20c298699411/lib/types.nix#L149

Merge function should work the other way round - replace default values with configuration
