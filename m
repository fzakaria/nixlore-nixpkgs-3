From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Sun, 04 Mar 2018 21:51:02 +0000
Message-ID: <36268.c370267409@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370267409
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srid The channel version `nixos-18.03pre130719.a66ce38acea` is still pointing at the unstable channel release that included nix 2.0.

I think `sudo nix-channel --rollback` will only undo the immediately previous update. Could you have done `nixos-rebuild --switch --upgrade` multiple times trying to fix it? I think that means you would have updated the channel multiple times (even though it would have fetched the same current channel version), so the immediately previous channel release is still the new one.

If that's the case, you can `nix-channel --rollback <generation>` to roll back to a specific channel generation though. You should be able to look in the files matching `/nix/var/nix/profiles/per-user/root/channels-*-link/nixos/svn-revision` to find out which is the latest generation you have that doesn't have `130719.a66ce38acea`, and rollback to that one.
