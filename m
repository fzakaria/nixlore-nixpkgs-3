From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Thu, 26 Mar 2020 18:44:46 +0000
Message-ID: <83438.rc398809418@nixpkgs.nixlore.dev>
In-Reply-To: <83438.patch.a55600c48476@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.patch.a55600c48476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r398809418
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/{bin,share}
> +    cp -r . $out/share/discourse
> +  '';
> +
> +  passthru = {
> +    inherit rubyEnv;
> +  };

Consider adding `passthru.tests` also.
