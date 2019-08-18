From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-proxy: init at 1.1.0
Date: Sun, 18 Aug 2019 13:17:10 +0000
Message-ID: <55032.rc314985174@nixpkgs.nixlore.dev>
In-Reply-To: <55032.rc254502307@nixpkgs.nixlore.dev>
References: <55032@nixpkgs.nixlore.dev> <55032.rc254502307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55032#discussion_r314985174
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-proxy/default.nix b/pkgs/development/python-modules/django-proxy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  meta = with lib; {
> +    description = "Simple HTTP proxy service as a Django app";
> +    homepage = https://github.com/mjumbewu/django-proxy;
> +    maintainers = with maintainers; [ peterromfeldhk ];
> +    license = with licenses; [ unfree ]; # no license

It's the two clause BSD license. (`lib.licenses.bsd2` in nix)
