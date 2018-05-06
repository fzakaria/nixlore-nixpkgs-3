From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.11
Date: Sun, 06 May 2018 14:36:05 +0000
Message-ID: <39930.rc186292809@nixpkgs.nixlore.dev>
In-Reply-To: <39930.patch.88437b54d924@nixpkgs.nixlore.dev>
References: <39930@nixpkgs.nixlore.dev> <39930.patch.88437b54d924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39930#discussion_r186292809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "13zbgkj6y0qhvn5jpkrqbd4jjxjr789k228iwma5hjfh1nx7ghyb";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm 644 z.sh $out/share/z.sh

For shell integration something like this would be helpful:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/fzf/default.nix#L44
