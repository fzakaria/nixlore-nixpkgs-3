From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix is not in binary cache for aarch64
Date: Mon, 04 Nov 2019 06:13:12 +0000
Message-ID: <72717.c549233563@nixpkgs.nixlore.dev>
In-Reply-To: <72717@nixpkgs.nixlore.dev>
References: <72717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72717#issuecomment-549233563
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Wonder if 3.7.0 (on master, not 19.09) has the same behavior?
* Nix includes a vendored copy of `nlohmann_json`, providing this as a buildInput seems redundant and potentially problematic (although mostly redundant)

Perhaps it can just be dropped? Looks like all tags of 2.0 have the file, so maybe only needed for nix1? Only limits this issue to nix1, and kinda dodges the real issue of the tests taking too long on aarch64.
