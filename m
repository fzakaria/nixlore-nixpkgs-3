From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.8.10 -> 12.10.6
Date: Wed, 15 Apr 2020 13:09:32 +0000
Message-ID: <85293.rc408827929@nixpkgs.nixlore.dev>
In-Reply-To: <85293.patch.755554808fb6@nixpkgs.nixlore.dev>
References: <85293@nixpkgs.nixlore.dev> <85293.patch.755554808fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85293#discussion_r408827929
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -89,7 +89,7 @@ let
>  
>        bundle exec rake gettext:po_to_json RAILS_ENV=production NODE_ENV=production
>        bundle exec rake rake:assets:precompile RAILS_ENV=production NODE_ENV=production
> -      bundle exec rake webpack:compile RAILS_ENV=production NODE_ENV=production NODE_OPTIONS="--max_old_space_size=2048"
> +      bundle exec rake webpack:compile RAILS_ENV=production NODE_ENV=production NODE_OPTIONS="--max_old_space_size=4096"

Well, this used to be set to `4096`, but that fails when building on i686. Can you try a slightly smaller increase?
