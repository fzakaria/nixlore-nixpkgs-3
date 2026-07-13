From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Mon, 13 Jul 2026 17:48:15 +0000
Message-ID: <539572.rc3572906265@nixpkgs.nixlore.dev>
In-Reply-To: <539572.patch.2a6c58c554cf@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev> <539572.patch.2a6c58c554cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#discussion_r3572906265
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713174815.85NJl-Trs8tz1q_IhnkNKpm1h_peFbw2bXD-aSWs3yQ@z>

> diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
> @@ -10,12 +10,14 @@
>  }:
>  
>  let
> -  openjfx_jdk = openjfx21.override { withWebKit = true; };
> +  openjfxJdk = openjfx21.override { withWebKit = true; };

why this rename?
