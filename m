From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macse: init at 2.03
Date: Thu, 05 Sep 2019 16:17:52 +0000
Message-ID: <63117.rc321358362@nixpkgs.nixlore.dev>
In-Reply-To: <63117.patch.e4108becbe72@nixpkgs.nixlore.dev>
References: <63117@nixpkgs.nixlore.dev> <63117.patch.e4108becbe72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63117#discussion_r321358362
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macse/default.nix b/pkgs/applications/science/biology/macse/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "https://bioweb.supagro.inra.fr/${pname}/releases/${pname}_v${version}.jar";
> +    sha256 = "0jnjyz4f255glg37rawzdv4m6nfs7wfwc5dny7afvx4dz2sv4ssh";
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  phases = "installPhase";

@bzizou please see https://github.com/NixOS/nixpkgs/issues/28910.
