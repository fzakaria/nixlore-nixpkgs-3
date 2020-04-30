From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions: Add descriptions, homepage and license to all upstream extensions
Date: Thu, 30 Apr 2020 22:39:36 +0000
Message-ID: <86396.rc418328932@nixpkgs.nixlore.dev>
In-Reply-To: <86396.patch.56562a30367d@nixpkgs.nixlore.dev>
References: <86396@nixpkgs.nixlore.dev> <86396.patch.56562a30367d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86396#discussion_r418328932
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -829,7 +829,10 @@ in
>                                . $dev/include/
>        '';
>  
> -      meta.maintainers = lib.teams.php.members;
> +      meta = {
> +        description = "PHP upstream extension: ${name}";
> +        inherit (php.meta) maintainers homepage license;
> +      };

While I agree with the overall idea, I have two questions:

* is it really a good idea to use PHP's license for an arbitrary extension? If it's forgotten to add one, I'd prefer to have no license specified rather than a wrong one.
* should we merge those defaults with `args` in this function using `lib.recursiveUpdate` then? If e.g. an extension only defines `meta.maintainers`, the other values wouldn't exist due to the use of the `//`-operator.
