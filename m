From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.27 -> 0.29
Date: Mon, 10 Oct 2016 06:13:12 +0000
Message-ID: <17015.c252542951@nixpkgs.nixlore.dev>
In-Reply-To: <17015@nixpkgs.nixlore.dev>
References: <17015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17015#issuecomment-252542951
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc many thanks for the output! I am fairly busy this week presenting my Ph.D. thesis, but I promise to have a look on it by the end of the week.

When I originally tried this, it worked for a btrfs partition on a GPT disk via `nix-shell`. It has been a while since then and this PR needs more work, for sure. Others are using it in a different way, e.g., embedded in initrd (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/grow-partition.nix), so sfdisk is copied there. Perhaps I need to revert back to `sed` from `substituteInPlace`, so that it works again like that.
