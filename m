From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Mon, 16 Sep 2019 07:55:27 +0000
Message-ID: <57036.rc324544783@nixpkgs.nixlore.dev>
In-Reply-To: <57036.rc324518371@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.rc324518371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r324544783
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/minidlna.nix b/nixos/tests/minidlna.nix
> @@ -0,0 +1,39 @@
> [...]
> +  name = "minidlna";
> +
> +  nodes = {
> +    server =
> +      { ... }:
> +      {
> +        imports = [ ../modules/profiles/minimal.nix ];
> +        networking.firewall.allowedTCPPorts = [ 8200 ];

Personally, i use it solely with the tcp port 8200 and it run fine so far ;)
Also, I checked my configuration, and indeed i opened that port myself.

Then again, that was the current behavior so i kept it.
The proposed patch is about allowing more configuration, not behavior change.

Also, i don't really know what's preventing this to be merged already so i'd rather not change the scope just yet ;)
