From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: init at 1.6.0
Date: Wed, 13 Nov 2019 12:38:01 +0000
Message-ID: <73087.rc345735318@nixpkgs.nixlore.dev>
In-Reply-To: <73087.patch.a4e600e9d3d9@nixpkgs.nixlore.dev>
References: <73087@nixpkgs.nixlore.dev> <73087.patch.a4e600e9d3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73087#discussion_r345735318
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  cargoSha256 = "0cp8q3qags01s6v3kbghxyzz1hc5rhq6jf15fzz10d1l8mrmw4cy";
> +
> +  nativeBuildInputs = [ nodejs ];
> +
> +  patchPhase = ''
> +    rm build.rs
> +    ln -s ${texlab-citeproc-build-deps}/lib/node_modules/citeproc/node_modules src/citeproc/js

would you mind moving this to the `preBuild` below?
