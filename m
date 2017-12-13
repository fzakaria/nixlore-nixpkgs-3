From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Make less known wayland compositors usable
Date: Wed, 13 Dec 2017 12:11:34 +0000
Message-ID: <32285.rc156641413@nixpkgs.nixlore.dev>
In-Reply-To: <32285.patch.a23b2ed704f6@nixpkgs.nixlore.dev>
References: <32285@nixpkgs.nixlore.dev> <32285.patch.a23b2ed704f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32285#discussion_r156641413
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/velox/default.nix b/pkgs/applications/window-managers/velox/default.nix
> @@ -1,25 +1,53 @@
> [...]
> +  self = {
> +    swc = callPackage ./swc.nix {};
> +    wld = callPackage ./wld.nix {};
> +    dmenu-wayland = callPackage ./dmenu.nix {};
> +    st-wayland = callPackage ./st.nix {
> +      conf = stConf;
> +      patches = stPatches;
> +    };

why not add these to all-packages.nix?
