From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Fri, 03 Nov 2017 01:38:36 +0000
Message-ID: <31137.c341604884@nixpkgs.nixlore.dev>
In-Reply-To: <31137@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#issuecomment-341604884
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you show `/nix/store/shm37242gb6m7nvnjg27a1x83ib6vrcz-node_modules`?

`fetchNodeModules` moves rather than copies to `$out`. Or [this line](https://github.com/NixOS/nixpkgs/pull/31137/commits/d48662b75bbfd2d8fcb2a037698ac8478019ea69#diff-e4f5f72b1be5f9524ba0c733eb0bfb12R19) could be replaced with `cp -r node_modules $out` so that build directory has the output.
