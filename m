From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add modules for tinydns and dnscache from djbdns
Date: Sun, 17 Sep 2017 00:57:59 +0000
Message-ID: <29450.rc139298874@nixpkgs.nixlore.dev>
In-Reply-To: <29450.rc139284498@nixpkgs.nixlore.dev>
References: <29450@nixpkgs.nixlore.dev> <29450.rc139284498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29450#discussion_r139298874
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/djbdns/default.nix b/pkgs/tools/networking/djbdns/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cd $out;
> +    tar xzvf ${manSrc};
> +    for n in 1 5 8; do
> +      mkdir -p man/man$n;
> +      mv -iv djbdns-man/*.$n man/man$n;
> +    done;
> +    rm -rv djbdns-man;
> +  '';

Sorry, forgot to add that -- fixed in new commits!
