From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.11
Date: Fri, 04 May 2018 08:48:35 +0000
Message-ID: <39930.rc186021904@nixpkgs.nixlore.dev>
In-Reply-To: <39930.rc186008589@nixpkgs.nixlore.dev>
References: <39930@nixpkgs.nixlore.dev> <39930.rc186008589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39930#discussion_r186021904
X-GitHub-Login: jD91mZM2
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

I can't see if the autojump package is doing this, but I know that grml-zsh-config isn't. Not sure it's possible.
