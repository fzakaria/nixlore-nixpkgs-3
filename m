From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Fri, 22 May 2020 12:24:43 +0000
Message-ID: <87928.rc429215488@nixpkgs.nixlore.dev>
In-Reply-To: <87928.rc426179853@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.rc426179853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r429215488
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/htmlbeautifier/default.nix b/pkgs/development/web/htmlbeautifier/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "htmlbeautifier";
> +  gemfile = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;
> +  exes = [ "htmlbeautifier" ];
> +
> +  # toString prevents the update script from being copied into the nix store
> +  passthru.updateScript = toString ./update;

> Do all bundlerApp packages use such an update script?

Most "simple ruby packages" do, since: https://github.com/NixOS/nixpkgs/pull/64822.
