From: "whohoho" <whohoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jack tools
Date: Thu, 22 Nov 2018 01:05:38 +0000
Message-ID: <48684.rc235577269@nixpkgs.nixlore.dev>
In-Reply-To: <48684.rc226465532@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev> <48684.rc226465532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684#discussion_r235577269
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +#  configureFlags = [
> +#    "--with-faac-prefix=${faac}"
> +#    "--with-lame-prefix=${lame.lib}"
> +#  ];
> +
> +  buildPhase = ''
> +    make mk-local-c-common

it first needs to build stuff in c-common, and there is a  binary (jack-lxvst) that cannot be build because of missing libraries (steinberg vst3-sdk)
