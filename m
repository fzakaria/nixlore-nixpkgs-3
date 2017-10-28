From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usync: init at 0.0.3
Date: Sat, 28 Oct 2017 11:18:20 +0000
Message-ID: <30814.rc147552145@nixpkgs.nixlore.dev>
In-Reply-To: <30814.patch.977bf2ec9a98@nixpkgs.nixlore.dev>
References: <30814@nixpkgs.nixlore.dev> <30814.patch.977bf2ec9a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30814#discussion_r147552145
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/usync/default.nix b/pkgs/applications/misc/usync/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "ebzzry";
> +    repo = pname;
> +    rev = "9c87ea8a707a47c3d7f6ef94d07591c5ab594282";
> +    sha256 = "1r05gw041fz9dkkb70zd6kqw9dd8dhpv87407qxqg43pd7x47kf4";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Or `install -m 555 -Dt $out/bin $pname`
