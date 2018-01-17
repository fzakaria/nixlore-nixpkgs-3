From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 07:10:39 +0000
Message-ID: <33886.rc161970535@nixpkgs.nixlore.dev>
In-Reply-To: <33886.patch.ca243391b55b@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.patch.ca243391b55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161970535
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprelude/default.nix b/pkgs/development/libraries/libprelude/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "localstatedir=\${TMPDIR}"
> +    "sysconfdir=\${out}/etc"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.prelude-siem.org/projects/libprelude;
> +    description = "IDMEF transport library used by all Prelude agents";
> +    license = licenses.gpl2;

Seemingly, it is under `licenses.gpl2Plus`: https://github.com/Prelude-SIEM/libprelude/blob/855888af18f38433322e24589bc254bc2ea9ec85/src/common.c#L10
