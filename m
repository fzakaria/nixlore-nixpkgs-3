From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: init at 0.7.0
Date: Fri, 21 Jun 2019 21:06:21 +0000
Message-ID: <63610.rc296394538@nixpkgs.nixlore.dev>
In-Reply-To: <63610.rc296346043@nixpkgs.nixlore.dev>
References: <63610@nixpkgs.nixlore.dev> <63610.rc296346043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63610#discussion_r296394538
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "0qq2kp9h91rirlhml5vyzmi7rd4v3pkqjk2bn7mvdn578jnwww24";
> +  };
> +
> +  buildFlagsArray = ''
> +    -ldflags=
> +        -X main.version=${version}
> +        -X main.commit=751e61129f5703d9240d4c815bd8b79b5b4c6990
> +        -X main.date=2019-06-16

What's the motivation behind this suggestion? All three show up in `conftest --version`:
```
Version: 0.7.0
Commit: 751e61129f5703d9240d4c815bd8b79b5b4c6990
Date: 2019-06-16
```

In my opinion, it's better to include the information than to remove it. The defaults leave a lot to be desired: https://github.com/instrumenta/conftest/blob/v0.7.0/conftest.go#L41-L45
