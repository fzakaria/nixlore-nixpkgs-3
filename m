From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit: Parametrise cgit subdirectory
Date: Mon, 11 Jun 2018 10:53:55 +0000
Message-ID: <41799.c396203223@nixpkgs.nixlore.dev>
In-Reply-To: <41799@nixpkgs.nixlore.dev>
References: <41799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41799#issuecomment-396203223
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Reply to a message that disappeared:]

It shouldn't since it's escaped.
But a forward slash is missing, I'll add it.

On Mon, Jun 11, 2018 at 09:37:33AM +0000, Jörg Thalheim wrote:
> Mic92 commented on this pull request.
> 
> 
> 
> > @@ -18,8 +25,17 @@ in
>        type = types.bool;
>        description = ''
>          If true, enable cgit (fast web interface for git repositories) as a
> -        sub-service in lighttpd. cgit will be accessible at
> -        http://yourserver/cgit
> +        sub-service in lighttpd.
> +      '';
> +    };
> +
> +    subdir = mkOption {
> +      default = "cgit";
> +      example = "";
> +      type = types.str;
> +      description = ''
> +        The subdirectory in which to serve cgit. The web application will be
> +        accessible at http://yourserver''${subdir}
> 
> This will rebuild the manual if `subdir` is changed from the default.
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/41799#pullrequestreview-127496019
