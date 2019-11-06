From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfda: init at 0.2.1
Date: Wed, 06 Nov 2019 13:04:16 +0000
Message-ID: <72875.rc343082235@nixpkgs.nixlore.dev>
In-Reply-To: <72875.patch.16ddedf201b4@nixpkgs.nixlore.dev>
References: <72875@nixpkgs.nixlore.dev> <72875.patch.16ddedf201b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72875#discussion_r343082235
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/pyfda/default.nix b/pkgs/applications/science/misc/pyfda/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rm -rf pyfda/tests/widgets
> +  '';
> +
> +  preCheck = ''
> +    export HOME=`mktemp -d`
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
