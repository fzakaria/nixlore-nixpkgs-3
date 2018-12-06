From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-genphrase: init at 0.1
Date: Thu, 06 Dec 2018 19:27:49 +0000
Message-ID: <51631.rc239583072@nixpkgs.nixlore.dev>
In-Reply-To: <51631.patch.007e177f9040@nixpkgs.nixlore.dev>
References: <51631@nixpkgs.nixlore.dev> <51631.patch.007e177f9040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51631#discussion_r239583072
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/genphrase.nix b/pkgs/tools/security/pass/extensions/genphrase.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  installTargets = "globalinstall";
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  postFixup = ''
> +    substituteInPlace $out/lib/password-store/extensions/genphrase.bash \
> +      --replace '$EXTENSIONS' '$(dirname "$0")/../lib/password-store/extensions/'

`$EXTENSIONS` is only used to find self resources, so it is better replaced with reference to `$out/lib/password-store/extensions`.

```suggestion
      --replace '$EXTENSIONS' "$out/lib/password-store/extensions"
```
