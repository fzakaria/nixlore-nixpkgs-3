From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 29 Oct 2018 12:20:17 +0000
Message-ID: <49376.rc228902272@nixpkgs.nixlore.dev>
In-Reply-To: <49376.rc228895620@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.rc228895620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r228902272
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    mkdir -pv $out/share/netlogo
> +    cp -rv app readme.md $out/share/netlogo
> +
> +    # launcher with `cd` is required b/c otherwise the model library isn't usable
> +    launcher="$out/bin/netlogo"
> +    mkdir -p $out/bin
> +    echo "#!/usr/bin/env bash" > $launcher

Good point, I didn't know that. Thanks!
