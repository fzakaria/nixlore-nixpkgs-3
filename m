From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jump: init at 0.23.0
Date: Wed, 01 May 2019 16:49:04 +0000
Message-ID: <60631.rc280133816@nixpkgs.nixlore.dev>
In-Reply-To: <60631.rc280123804@nixpkgs.nixlore.dev>
References: <60631@nixpkgs.nixlore.dev> <60631.rc280123804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60631#discussion_r280133816
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/jump/default.nix b/pkgs/tools/system/jump/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  modSha256 = "1fzsm85c31vkdw80kijxmjhk8jyhjz8b21npgks2qrnizhm6iaf8";
> +
> +  outputs = [ "out" "man"];
> +  postInstall = ''
> +    install -D --mode=444 man/j.1 man/jump.1 -t $man/man/man1/
> +
> +    # generate completion scripts for jump
> +    export HOME=$(mktemp -d)

Done, I cannot get it to work without `$HOME`, so I did what you suggested.
