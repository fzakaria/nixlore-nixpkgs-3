From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate propagatedUserEnvPkgs
Date: Thu, 05 Jul 2018 17:11:47 +0000
Message-ID: <43049.c402791599@nixpkgs.nixlore.dev>
In-Reply-To: <43049@nixpkgs.nixlore.dev>
References: <43049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43049#issuecomment-402791599
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, it wouldn't be hard to add support for propagatedUserEnvPkgs to nix run.

Is it worth supporting though? It seems like something that will hit you in a lot of different ways - not just ```nix run```. I often will do a ```nix build``` and then execute directly with ```./result/bin/*``` & hit this especially with Qt stuff.

Also ```exportReferencesGraph``` doesn't recognize propagatedUserEnvPkgs. This is probably correct behavior but also unexpected in some cases. If you want to make an ISO or use nix-bundle, you will have to specify them manually (or hope that it ends up in the closure for some other reason). It makes more sense to me to just use makeWrapper - even if that will lead to bigger closure sizes.
