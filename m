From: "rtacconi" <rtacconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blood: init at 0.0.30
Date: Sat, 02 Jan 2027 14:38:30 +0000
Message-ID: <610538.rc5122839547@nixpkgs.nixlore.dev>
In-Reply-To: <610538.rc5122740528@nixpkgs.nixlore.dev>
References: <610538@nixpkgs.nixlore.dev> <610538.rc5122740528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610538#discussion_r5122839547
X-GitHub-Login: rtacconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk_15
> +    (darwinMinVersionHook "15.0")
> +  ];
> +
> +  dontConfigure = true;

removed dontConfigure instead of commenting it, because the source has nothing to configure.
