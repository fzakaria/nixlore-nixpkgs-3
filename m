From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 15 Jun 2020 00:13:44 +0000
Message-ID: <66601.c643842954@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-643842954
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim I think your 2 edits to the [Nvidia NixOS wiki article](https://nixos.wiki/wiki/Nvidia) are in error:

* https://nixos.wiki/index.php?title=Nvidia&diff=4211&oldid=4189
  * This one changes `offload.enable = true` to `sync.enable = true;` in the "Offload" section, which achieves the exact opposite effect.
  * Also changes `prime` back to `optimus_prime`.
* https://nixos.wiki/index.php?title=Nvidia&diff=4189&oldid=4161
  * This one changes `prime` back to `optimus_prime`.

I believe you may have missed the

> Currently only in unstable, to be included in 20.09.

mentioned there, and changed it back because those settings don't exist in 20.03 (this sentence also currently unfortunately is present in only 1 of the 2 sections that refer to 20.09-only attributes).

I think we should undo the first change, and modify the second change so that it describes how to enable sync mode for _both_ 20.09 (unstable) and 20.03.
