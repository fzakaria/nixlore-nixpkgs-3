From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Sat, 16 May 2020 18:43:02 +0000
Message-ID: <87928.rc426179853@nixpkgs.nixlore.dev>
In-Reply-To: <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r426179853
X-GitHub-Login: doronbehar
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

Question: Do all bundlerApp packages use such an update script? The script it self seems trivial that I doubt there is no generic way of doing so. It seems there is _something_ related to that according to https://nixos.org/nixpkgs/manual/#sec-language-ruby
