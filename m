From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-server-standalone: restore htmlunit-driver support
Date: Sat, 14 Jan 2017 00:18:57 +0000
Message-ID: <21868.rc96099036@nixpkgs.nixlore.dev>
In-Reply-To: <21868.patch.f0c230c2c7cc@nixpkgs.nixlore.dev>
References: <21868@nixpkgs.nixlore.dev> <21868.patch.f0c230c2c7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21868#discussion_r96099036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/htmlunit-driver/default.nix b/pkgs/development/tools/selenium/htmlunit-driver/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/SeleniumHQ/htmlunit-driver/releases/download/${version}/htmlunit-driver-standalone-${version}.jar";
> +    sha256 = "1wrbam0hb036717z3y73lsw4pwp5sdiw2i1818kg9pvc7i3fb3yn";
> +  };
> +
> +  unpackPhase = "true";
> +
> +  buildInputs = [ ];

this line can be removed.
