From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tmp-postgres: Add pginit dependency
Date: Wed, 06 Dec 2017 07:35:35 +0000
Message-ID: <32324.c349559058@nixpkgs.nixlore.dev>
In-Reply-To: <32324@nixpkgs.nixlore.dev>
References: <32324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32324#issuecomment-349559058
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know some way I can propagate the pginit program (necessary for this library to function) onto the PATH of a nix-shell?

I don't think there's an easy way to accomplish that. The proper solution for this problem is for `tmp-postgres` to compile the full path to `pginit` into it's code rather than relying on `$PATH`.
