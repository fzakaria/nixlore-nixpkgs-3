From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Mon, 08 Apr 2019 09:06:59 +0000
Message-ID: <57036.rc272948820@nixpkgs.nixlore.dev>
In-Reply-To: <57036.rc272852636@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.rc272852636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r272948820
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -66,7 +96,37 @@ in
> [...]
> +        The contents of MiniDLNA's configuration file.
> +        When the service is activated, a basic template is generated
> +        from the current options opened here.
> +      '';
> +    };
> +
> +    services.minidlna.extraConfig = mkOption {
> +      type = types.str;

This seems to be fine with types.lines as well, fixing.
