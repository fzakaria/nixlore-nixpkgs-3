From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx/gitweb: add some (crucial) options
Date: Sat, 14 Dec 2019 19:29:48 +0000
Message-ID: <75602.rc357934081@nixpkgs.nixlore.dev>
In-Reply-To: <75602.patch.ed52a6567c03@nixpkgs.nixlore.dev>
References: <75602@nixpkgs.nixlore.dev> <75602.patch.ed52a6567c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75602#discussion_r357934081
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/gitweb.nix b/nixos/modules/services/web-servers/nginx/gitweb.nix
> @@ -17,13 +18,45 @@ in
> [...]
> +      '';
> +    };
> +
> +    group = mkOption {
> +      default = "nginx";
> +      type = types.str;
> +      description = ''
> +        Group that the CGI process will belong to. (Set to <literal>config.services.gitolite.group</literal> if you are using gitolite.)

Why does it need to be set to gitolite if we're using gitolite? repos are not world-redable in the gitolite state directory?
