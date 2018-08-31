From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 05:35:52 +0000
Message-ID: <45730.rc214247970@nixpkgs.nixlore.dev>
In-Reply-To: <45730.r151262461@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev> <45730.r151262461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#discussion_r214247970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakemake/default.nix b/pkgs/development/python-modules/snakemake/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "adffe7e24b4a613a9e8bf0a2a320b3cea236d86afb9132bb0bbbc08b8e35a3a3";
> +  };
> +
> +  doCheck = false; # Tests depend on Google Cloud credentials at ${HOME}/gcloud-service-key.json
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://snakemake.bitbucket.io";
> +    license = "MIT";

Use `licenses.mit`.
