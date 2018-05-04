From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.11
Date: Fri, 04 May 2018 10:02:02 +0000
Message-ID: <39930.rc186038887@nixpkgs.nixlore.dev>
In-Reply-To: <39930.rc186008589@nixpkgs.nixlore.dev>
References: <39930@nixpkgs.nixlore.dev> <39930.rc186008589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39930#discussion_r186038887
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/z/default.nix b/pkgs/tools/z/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "13zbgkj6y0qhvn5jpkrqbd4jjxjr789k228iwma5hjfh1nx7ghyb";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  installPhase = ''
> +    install -Dm 644 z.sh $out/share/z.sh

In fact, a common way is to provide a script that returns the path of the script (since the path of the script in the nix store is not static).
For instance, `fzf` provides a script `fzf-share` that can be sourced in your bashrc file `source $(fzf-share)/completion.bash`.
See https://github.com/NixOS/nixpkgs/blob/ae702c68ccc5a8adf3178c880cfba9afcfcbf1f3/pkgs/tools/misc/fzf/default.nix#L44
