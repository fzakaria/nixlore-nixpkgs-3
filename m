From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 28 Mar 2016 09:16:34 +0000
Message-ID: <10851.c202317539@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202317539
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would you check for downloading the patched packages under the binary caches if you need the result of the non-patched builds to figure out what has to be patched, and thus the hash of the patched binaries?

Well, technically one could query the binary cache for references relatively cheaply, as *.narinfo does contain that information. (See e.g. `curl http://cache.nixos.org/la5imi1602jxhpds9675n2n2d0683lbq.narinfo`.) But we would probably have to change the way nix evaluation works; it seems cleaner if we stay within the nix language, as depending on anything remote _during evaluation_ is problematic.
