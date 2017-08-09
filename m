From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_ssl_cert: init at 1.51.0
Date: Wed, 09 Aug 2017 10:47:52 +0000
Message-ID: <28069.rc132150055@nixpkgs.nixlore.dev>
In-Reply-To: <28069.patch.6fecd014ff30@nixpkgs.nixlore.dev>
References: <28069@nixpkgs.nixlore.dev> <28069.patch.6fecd014ff30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28069#discussion_r132150055
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchgit {
> +    url = https://github.com/matteocorti/check_ssl_cert;
> +    rev = "4e31a82008a48cd6efb82914e0bb1e136b339a31"; # v1.51.0
> +    sha256 = "1x1lcxxgzvjznn1iyla4hmc02c0vqdbzvd8xj61niknm02q07lcf";
> +  };
> +
> +  buildInputs = [ makeWrapper file ];
> +  #nativeBuildInputs = [ makeWrapper ];

Should be removed, although I don't actually know where makeWrapper should be
