From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mididings: init at 20151117
Date: Sun, 23 Jun 2019 16:31:02 +0000
Message-ID: <63207.rc296488718@nixpkgs.nixlore.dev>
In-Reply-To: <63207.rc296488260@nixpkgs.nixlore.dev>
References: <63207@nixpkgs.nixlore.dev> <63207.rc296488260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63207#discussion_r296488718
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mididings/default.nix b/pkgs/tools/audio/mididings/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # to read/write standard MIDI files
> +    ++ [ pysmf ]
> +    # so mididings knows where to look for config files
> +    ++ [ pyxdg ];
> +
> +  preBuild = with stdenv.lib.versions; ''
> +    substituteInPlace setup.py \
> +      --replace boost_python "boost_python${major pythonPackages.python.version}${minor pythonPackages.python.version}"

Aren't these functions from `stdenv.lib.versions`?
