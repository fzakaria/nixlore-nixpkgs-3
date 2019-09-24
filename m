From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macse: init at 2.03
Date: Tue, 24 Sep 2019 06:22:29 +0000
Message-ID: <63117.rc327443725@nixpkgs.nixlore.dev>
In-Reply-To: <63117.rc327341496@nixpkgs.nixlore.dev>
References: <63117@nixpkgs.nixlore.dev> <63117.rc327341496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63117#discussion_r327443725
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macse/default.nix b/pkgs/applications/science/biology/macse/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    url = "https://bioweb.supagro.inra.fr/${pname}/releases/${pname}_v${version}.jar";
> +    sha256 = "0jnjyz4f255glg37rawzdv4m6nfs7wfwc5dny7afvx4dz2sv4ssh";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +  donUnpack = true; # not working?

Well, it's not documented yet I think, but present in many packages and only working in the unstable branch (see #65434). Furthermore, I did a typo! Well I remove this line... Thanks!
