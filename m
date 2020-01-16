From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Thu, 16 Jan 2020 14:32:26 +0000
Message-ID: <32659.c575177893@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-575177893
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. However, you may want to avoid using `nix copy` because it recompresses NARs, so it will be quite CPU-intensive when you're mirroring entire NixOS releases. The alternative is to mirror  .narinfo files and the .nar files they point to directly. You can get the .nar from the .narinfo, e.g.
```
# nix path-info --store https://cache.nixos.org --json /nix/store/jcv7h31hb0rvz79il6q4lghs7f7qcqb6-coreutils-8.31 | jq -r .[].url
nar/08m23594iql4bla3lklag0f9bhjwn10jps7nrv6b3rcya5kj77ql.nar.xz
```
