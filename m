From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 04:01:54 +0000
Message-ID: <33132.rc159023435@nixpkgs.nixlore.dev>
In-Reply-To: <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159023435
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    cp -a $pluginFundamental/*        plugins/Fundamental
> +    cp -a $pluginBefco/*              plugins/Befaco
> +    cp -a $pluginESeries/*            plugins/ESeries
> +    cp -a $pluginAudibleInstruments/* plugins/AudibleInstruments
> +  '';
> +
> +  patches = [
> +    # patch to work with xmonad

Use `fetchpatch`. To extract patch from GitHub commit, append `.patch` at the end, for example: https://github.com/sorki/Rack/commit/e1a81a44e400c23b5239d941e9cc4943009ea714.patch
