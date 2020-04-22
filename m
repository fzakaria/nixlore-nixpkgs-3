From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babashka: 0.0.78 -> 0.0.89
Date: Wed, 22 Apr 2020 09:09:41 +0000
Message-ID: <84350.rc412809806@nixpkgs.nixlore.dev>
In-Reply-To: <84350.rc412809469@nixpkgs.nixlore.dev>
References: <84350@nixpkgs.nixlore.dev> <84350.rc412809469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84350#discussion_r412809806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -1,24 +1,25 @@
> [...]
> +    sha256 = "1hv37lvpvyxq7788kd3ig90mwzr72h3za30yhk9gcwynmnga0gin";
>    };
>  
>    dontUnpack = true;
>  
> -  buildInputs = [ graalvm8 ];
> +  LC_ALL = "en_US.UTF-8";
> +  buildInputs = [ graalvm8 glibcLocales ];

Same applies to `graalvm8`:

```suggestion
  nativeBuildInputs = [ graalvm8 glibcLocales ];
```
