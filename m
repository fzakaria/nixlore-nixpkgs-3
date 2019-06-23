From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mididings: init at 20151117
Date: Sun, 23 Jun 2019 19:12:41 +0000
Message-ID: <63207.rc296494591@nixpkgs.nixlore.dev>
In-Reply-To: <63207.rc296488260@nixpkgs.nixlore.dev>
References: <63207@nixpkgs.nixlore.dev> <63207.rc296488260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63207#discussion_r296494591
X-GitHub-Login: ghost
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

@FRidh @matthiasbeyer They are. imported with `with stdenv.lib.versions;`
Needed because `pythonPackages.boost` library is at path `lib/libboost_python27.so`. Please let me know if there's a better way to find that library
