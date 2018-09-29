From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 12:48:18 +0000
Message-ID: <47519.rc221427196@nixpkgs.nixlore.dev>
In-Reply-To: <47519.patch.16a8e49ae9c5@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev> <47519.patch.16a8e49ae9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#discussion_r221427196
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -14,8 +12,8 @@ let
>      pname = "vagrant";
>      inherit version;
>  
> -    inherit ruby;
> -    gemdir = ./.;
> +    gemfile = writeText "Gemfile" "";
> +    lockfile = writeText "Gemfile.lock" "";

I guess this works because bundler isn’t actually used at runtime?
