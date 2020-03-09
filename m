From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Mon, 09 Mar 2020 11:36:04 +0000
Message-ID: <82003.rc389605678@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389552930@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389552930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389605678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/default.nix b/pkgs/tools/audio/alsaequal/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's#/usr/lib/ladspa/caps\.so#${caps}/lib/ladspa/caps\.so#g' ctl_equal.c pcm_equal.c
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p "$out/lib/alsa-lib"

TBH I don't know what's the best explanation for this, I just had that comment given to me in the past. I think it's a good practice since it's 1 less thing for the shell to process and 1 more thing Nix would do more reliably. It's a matter of taste so perhaps it's not that important. See https://discourse.nixos.org/t/what-is-the-difference-between-placeholder-out-and-out/4862
