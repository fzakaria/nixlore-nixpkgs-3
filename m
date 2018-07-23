From: "trizinix" <trizinix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revelation: init at 0.4.14
Date: Mon, 23 Jul 2018 21:34:49 +0000
Message-ID: <44022.rc204561367@nixpkgs.nixlore.dev>
In-Reply-To: <44022.rc204545679@nixpkgs.nixlore.dev>
References: <44022@nixpkgs.nixlore.dev> <44022.rc204545679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44022#discussion_r204561367
X-GitHub-Login: trizinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/revelation/default.nix b/pkgs/applications/misc/revelation/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0.4.14";
> +
> +  src = fetchurl {
> +    url = https://bitbucket.org/erikg/revelation/downloads/revelation-0.4.14.tar.bz2;
> +    sha256 = "2ab3d1d8bcc2f441feb58122ee6a0fe4070412228194843a180a7b1c9e910019";
> +  };
> +
> +  patches = [ ./remove-randpool.patch ];

The project depends on pycrypt which has been replaced by the successor pycrpytdom in nixpkgs. Randpool is now completely removed from pycryptdom because it was used in an insecure way by many authors. So my choices were to either add the deprecated pycrypt or to apply a patch. The later seemed to be a lot less intrusive.
