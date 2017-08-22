From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 22 Aug 2017 17:20:10 +0000
Message-ID: <26805.c324094276@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-324094276
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`targetPkgs.buildPackages.hello` would have a native build platform and host platform.

1. `splice.nix` would make a `targetPkgs.hello.nativeDrv = targetPkgs.buildPackages.hello`, and `targetPkgs.hello.crossDrv = targetPkgs.hello`, along with other such things for the other deps

2. `make-derivation.nix` fishes out the `nativeDrv` `crossDrv` and `__splice.*`.

3. Since there is no dedicated `build = build; host = build; target = target;` attribute set, the splicing for `depsBuildTarget` is conditional.

The two commits after the doc change do this [beware that github will display the commits chronologically and thus out of order with with all my rebasing].
