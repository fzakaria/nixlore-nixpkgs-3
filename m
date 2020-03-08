From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 13:12:18 +0000
Message-ID: <82003.rc389368133@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389350031@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389350031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389368133
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/default.nix b/pkgs/tools/audio/alsaequal/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    sha256 = "1w3g9q5z3nrn3mwdhaq6zsg0jila8d102dgwgrhj9vfx58apsvli";
> +  };
> +
> +  buildInputs = [ alsaLib ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +
> +  patches = [ ./makefile.patch ./false_error.patch ./caps_9.x.patch ];

These patches are taken from arch linux AUR package "alsaequal".

- "makefile.patch" adds executable permissions to resulting libraries and changes their destination directory from "usr/lib/alsa-lib" to "lib/alsa-lib" to better align with nixpkgs filesystem hierarchy.

- "false_error.patch" fixes control port check, which resulted in false error.

- "caps_9.x.patch" is due to name change of an "Eq" to "Eq10" method in version 9 of caps library.
