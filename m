From: "andywhite37" <andywhite37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.6.6 -> 0.6.7
Date: Mon, 06 May 2019 15:33:13 +0000
Message-ID: <60769.c489664938@nixpkgs.nixlore.dev>
In-Reply-To: <60769@nixpkgs.nixlore.dev>
References: <60769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60769#issuecomment-489664938
X-GitHub-Login: andywhite37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was following the guide here https://nixos.wiki/wiki/Nixpkgs - I believe I did run `nix-build -A rambox` and I could have sworn I ran `./result/bin/rambox`.  The app came up and the `About` page said `0.6.7`, so I assumed it was good.  That's why I checked those boxes, but I wasn't 100% clear on whether to check those boxes, so I probably shouldn't have.

I rebased my branch on master, and am trying to build again with `nix-build -A rambox`, but it is succeeding b/c I already have the output paths in my /nix/store.  I tried `rm result && nix-store --delete <paths>` where paths are various paths I see when I try to build, including the main path: `/nix/store/97yqbyyipqis3fzqibcir9wach11b049-rambox-0.6.7`.  Each time I try to delete something and try again, it doesn't ever seem to try to re-download the remote `.tar.gz`s and re-check the sha256s.

I've tried `nix-build --repair -A rambox` in hopes of rebuilding it again from scratch, but I get `repairing is not supported when building through the Nix daemon`.

Is there any easy way to force it to rebuild the package from scratch?  Or run the build without using cached artifacts?  I've searched the Nix wiki and google a bit for answers, but I'm not clear on what to do.  Thank you for any help!
