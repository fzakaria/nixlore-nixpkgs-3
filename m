From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: init at 0.4.0
Date: Wed, 21 Nov 2018 09:29:58 +0000
Message-ID: <50860.rc235310087@nixpkgs.nixlore.dev>
In-Reply-To: <50860.patch.46a652e7e38d@nixpkgs.nixlore.dev>
References: <50860@nixpkgs.nixlore.dev> <50860.patch.46a652e7e38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50860#discussion_r235310087
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "wtf";
> +    rev = "${version}";
> +    sha256 = "1vgjqmw27baiq9brmnafic3w3hw11p5qc6ahbdxi5n5n4bx7j6vn";
> +  };
> +
> +  buildFlagsArray = [ "-ldflags=" "-X main.version=${version}" ];
> +
> +  goDeps = ./deps.nix;

It looks to me like the deps are correctly vendored, so we should get rid of all the goDeps here.
