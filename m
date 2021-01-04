From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Mon, 04 Jan 2021 14:20:37 +0000
Message-ID: <83434.rc551343726@nixpkgs.nixlore.dev>
In-Reply-To: <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r551343726
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +        echo "timeout, restart maven to continue downloading"
> +      done
> +    '';
> +    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
> +    installPhase = ''
> +      find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete
> +      find $out/.m2 -type f -iname '*.pom' -exec sed -i -e 's/\r\+$//' {} \;
> +      '';

```suggestion
    '';

```
