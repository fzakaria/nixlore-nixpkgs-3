From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zmalllinugz: init at 5.3.8 (linux kernel version)
Date: Sun, 03 Nov 2019 15:24:16 +0000
Message-ID: <72714.rc341857092@nixpkgs.nixlore.dev>
In-Reply-To: <72714.rc341856144@nixpkgs.nixlore.dev>
References: <72714@nixpkgs.nixlore.dev> <72714.rc341856144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72714#discussion_r341857092
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zmalllinugz/default.nix b/pkgs/os-specific/linux/zmalllinugz/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  srcs = [ src config ];
> +
> +  dontConfigure=true;
> +  buildInputs = [ coreutils flex bison libelf bc hostname perl];
> +  
> +  unpackPhase = ''
> +    array=($srcs)

not sure what is the best to add tar.gz as source + the config. By default default unpackPhase will try to unpack the .config and fails. Any suggestion?
