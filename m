From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove bin/test
Date: Thu, 08 Sep 2016 09:19:12 +0000
Message-ID: <18403.c245541216@nixpkgs.nixlore.dev>
In-Reply-To: <18403@nixpkgs.nixlore.dev>
References: <18403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18403#issuecomment-245541216
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `all-packages.nix` is the right place to fix this. To me it looks like the `test` executable shouldn't be in there at all, so it's likely more a packaging issue.

Please don't remove `.nix-support` or `share` either. Random things like this cause more trouble than they're worth. (`share` won't be linked into your nix-profile or system at all except for whitelisted subdirectories. `nix-profile` won't be linked either)
