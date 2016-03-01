From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/copyPathToStore: annotate docstring
Date: Tue, 01 Mar 2016 16:03:59 +0000
Message-ID: <13592.c190785410@nixpkgs.nixlore.dev>
In-Reply-To: <13592@nixpkgs.nixlore.dev>
References: <13592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13592#issuecomment-190785410
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`copyPathToStore` will copy paths that aren't path literals. `copyPathToStore ./foo` is equivalent to `./foo`, but `map copyPathToStore aListOfNonLiteralPaths` is different from `aListOfNonLiteralPaths`. I needed this to programatically generate lists for the `patches` attribute.
