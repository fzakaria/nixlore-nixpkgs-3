From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Sat, 06 Jul 2019 22:48:52 +0000
Message-ID: <63898.rc300844238@nixpkgs.nixlore.dev>
In-Reply-To: <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev> <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300844238
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/guardian-agent/default.nix b/pkgs/tools/networking/guardian-agent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  nativeBuildInputs = [ openssh autossh x11_ssh_askpass ];
> +
> +  modSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  postInstall = ''
> +    mkdir -p $bin/bin $out/share/doc/${pname}

Perhaps use `pname` everywhere else in `postInstall`.
