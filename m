From: "ksixty" <ksixty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx/gitweb: add some (crucial) options
Date: Sat, 14 Dec 2019 15:49:41 +0000
Message-ID: <75602.rc357924500@nixpkgs.nixlore.dev>
In-Reply-To: <75602.rc357897900@nixpkgs.nixlore.dev>
References: <75602@nixpkgs.nixlore.dev> <75602.rc357897900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75602#discussion_r357924500
X-GitHub-Login: ksixty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/gitweb.nix b/nixos/modules/services/web-servers/nginx/gitweb.nix
> @@ -17,13 +18,45 @@ in
> [...]
> +      description = ''
> +        Group that the CGI process will belong to. (Set to <literal>config.services.gitolite.group</literal> if you are using gitolite.)
> +      '';
> +    };
> +
> +    virtualHost = mkOption {
> +      default = "_";
> +      type = types.string;

My bad! Fixed that.
