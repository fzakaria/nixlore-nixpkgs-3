From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Tue, 12 Jan 2021 09:33:44 +0000
Message-ID: <83438.rc555630104@nixpkgs.nixlore.dev>
In-Reply-To: <83438.rc398808679@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.rc398808679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r555630104
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    # XXX: Gemfile.lock needs to be patched with due to bundix expecting bundler 1.x
> +    # https://github.com/NixOS/nixpkgs/issues/68089
> +    # perl -i -p0e 's/BUNDLED WITH.*2.*$/BUNDLED WITH\n   1.17.2/s' $out/Gemfile.lock
> +
> +    # afterwards generate gemset.nix from repo checkout using
> +    # $ nix-shell -p bundix
> +    # $ bundix

this is no longer necessary, right?
