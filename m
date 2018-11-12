From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 12 Nov 2018 07:14:23 +0000
Message-ID: <49376.rc232551703@nixpkgs.nixlore.dev>
In-Reply-To: <49376.rc232465698@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.rc232465698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r232551703
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +
> +  installPhase = ''
> +    mkdir -pv $out/share/netlogo
> +    cp -rv app readme.md $out/share/netlogo
> +
> +    # launcher with `cd` is required b/c otherwise the model library isn't usable

Thank you!
