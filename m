From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell infra: Make sure packages get custom stdenv
Date: Tue, 22 Aug 2017 20:18:21 +0000
Message-ID: <28478.c324139817@nixpkgs.nixlore.dev>
In-Reply-To: <28478@nixpkgs.nixlore.dev>
References: <28478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28478#issuecomment-324139817
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you aware that `hackage-packages.nix` binds `stdenv` as an argument? Haskell packages in Nixpkgs never need `stdenv` as an argument -- it's always in scope. No lookup in `self` takes place.
