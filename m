From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolf-spectrum: init at 1.0.0
Date: Tue, 31 Mar 2020 19:34:21 +0000
Message-ID: <83579.rc401164092@nixpkgs.nixlore.dev>
In-Reply-To: <83579.rc401119786@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev> <83579.rc401119786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579#discussion_r401164092
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/lib/lv2
> +    #mkdir -p $out/lib/dssi
> +    mkdir -p $out/lib/vst
> +    mkdir -p $out/bin/
> +    cp -r bin/wolf-spectrum.lv2    $out/lib/lv2/
> +    #cp -r bin/wolf-spectrum-dssi*  $out/lib/dssi/
> +    cp -r bin/wolf-spectrum-vst.so $out/lib/vst/
> +    cp -r bin/wolf-spectrum        $out/bin/

Why would you need any headers?

What do you mean by correct install paths? I can tell you that this plugin worked in ardour5 with this setup... not sure what you want. :smile:
