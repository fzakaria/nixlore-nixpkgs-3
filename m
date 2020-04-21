From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2019.2.0 -> 3000.2
Date: Tue, 21 Apr 2020 17:31:40 +0000
Message-ID: <85561.rc412352706@nixpkgs.nixlore.dev>
In-Reply-To: <85561.rc411871377@nixpkgs.nixlore.dev>
References: <85561@nixpkgs.nixlore.dev> <85561.rc411871377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85561#discussion_r412352706
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -1,21 +1,43 @@
> [...]
> +
> +  defaultOverrides = [
> +    # can be unpinned once https://github.com/saltstack/salt/issues/56007 is resolved
> +    (mkOverride "msgpack" "0.6.2"
> +      "0c0q3vx0x137567msgs5dnizghnr059qi5kfqigxbz26jf2jyg7a")
> +  ];
> +
> +  mkOverride = attrname: version: sha256:

No specific reason, I just copied the code from somewhere else, though I agree that it’s overkill for a single package override.
