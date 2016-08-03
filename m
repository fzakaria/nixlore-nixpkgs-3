From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Wed, 03 Aug 2016 08:20:02 +0000
Message-ID: <17254.c237173928@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-237173928
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could go2nix also use `fix'` like it is in haskell and pypi2nix? that would mean go2nix would initially generate 2 package. `deps.nix` and `deps_overrides.nix`. on second run it would only regenerate `deps.nix`. so if you want to override somethin gin `deps.nix` you would do it via `deps_overrides.nix`.
