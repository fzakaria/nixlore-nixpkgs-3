From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 05:38:17 +0000
Message-ID: <45730.rc214248240@nixpkgs.nixlore.dev>
In-Reply-To: <45730.r151262461@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev> <45730.r151262461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#discussion_r214248240
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakemake/default.nix b/pkgs/development/python-modules/snakemake/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  doCheck = false; # Tests depend on Google Cloud credentials at ${HOME}/gcloud-service-key.json
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://snakemake.bitbucket.io";
> +    license = "MIT";
> +    description = "A workflow management system that aims to reduce the complexity of creating workflows by providing a fast and comfortable execution environment, together with a clean and modern specification language in python style. Snakemake workflows are essentially Python scripts extended by declarative code to define rules. Rules describe how to create output files from input files";

This is too long for description, move it to `longDescription` and use something shorter for `description`. You can get inspiration on [Repology](https://repology.org/metapackage/snakemake/packages).
