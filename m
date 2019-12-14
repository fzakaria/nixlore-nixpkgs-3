From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx/gitweb: add some (crucial) options
Date: Sat, 14 Dec 2019 19:30:28 +0000
Message-ID: <75602.rc357934121@nixpkgs.nixlore.dev>
In-Reply-To: <75602.patch.ed52a6567c03@nixpkgs.nixlore.dev>
References: <75602@nixpkgs.nixlore.dev> <75602.patch.ed52a6567c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75602#discussion_r357934121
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
> +    user = mkOption {
> +      default = "nginx";
> +      type = types.str;
> +      description = ''
> +        User that the CGI process will belong to. (Default almost surely will do.)

```suggestion
        Existing user that the CGI process will belong to. (Default almost surely will do.)
```
This requires the user to already exist, so better make that clear.
