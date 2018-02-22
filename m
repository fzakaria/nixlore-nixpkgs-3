From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 22 Feb 2018 20:39:44 +0000
Message-ID: <34028.rc170086175@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165249421@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165249421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170086175
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -65,23 +72,27 @@ in {
>              (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })

Yes, somehow I really managed to get this done. :smile: If you try to merge with `//` operator it doesn't work as this would discard my custom defaults as soon as the user defines something custom. After a lot of fiddling around, I discovered `recursiveUpdate`, which does exactly what I need here, together with the `locations` definitions and the well-dosed `mkForce` at `https://github.com/NixOS/nixpkgs/pull/34028/files#diff-8c50bc76feff6200b2774e17f7f44c52R199`.

I also tried to achieve that via `mkDefault` etc., but I could not find a way that worked. Which does not mean there isn't, but I don't understand enough of the priority attribute merging system to find it…
