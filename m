From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Thu, 06 Jun 2019 20:13:47 +0000
Message-ID: <62769.rc291352527@nixpkgs.nixlore.dev>
In-Reply-To: <62769.rc291276889@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev> <62769.rc291276889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#discussion_r291352527
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "--enable-eep"
> +  ];
> +
> +  preConfigure = "sh bootstrap.sh";
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool for displaying SIP calls message flows from terminal";
> +    homepage = https://github.com/irontec/sngrep;

Quotes are not needed. It is still in discussion whether it should be the convention. See https://github.com/NixOS/rfcs/pull/45
