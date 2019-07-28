From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Sun, 28 Jul 2019 23:46:56 +0000
Message-ID: <64321.rc308024373@nixpkgs.nixlore.dev>
In-Reply-To: <64321.rc307995112@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev> <64321.rc307995112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r308024373
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cnvkit/default.nix b/pkgs/applications/science/biology/cnvkit/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pandas
> +    matplotlib
> +    reportlab
> +    pyfaidx
> +    pysam
> +    future
> +    pillow
> +    cnvR

R is only needed for plotting and I have verified plots do work from the CLI. I'm unsure how to even test cnvlib since I'm ignorant of any dependents. The library excluding plotting functions should still work in the absence of R though. Do you have any suggestions on how to resolve this?
