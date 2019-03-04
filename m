From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_12: init at go 1.12
Date: Mon, 04 Mar 2019 17:13:48 +0000
Message-ID: <56500.rc262157722@nixpkgs.nixlore.dev>
In-Reply-To: <56500.patch.252376c617aa@nixpkgs.nixlore.dev>
References: <56500@nixpkgs.nixlore.dev> <56500.patch.252376c617aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56500#discussion_r262157722
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
> @@ -0,0 +1,244 @@
> [...]
> +  '';
> +
> +  setupHook = ./setup-hook.sh;
> +
> +  disallowedReferences = [ goBootstrap ];
> +
> +  meta = with stdenv.lib; {
> +    branch = "1.11";

Probably should be `branch = "1.12";`? (This was in an earlier version of this PR, looks like the commit was dropped?)
