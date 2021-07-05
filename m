From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Mon, 05 Jul 2021 21:25:15 +0000
Message-ID: <74999.rc664130975@nixpkgs.nixlore.dev>
In-Reply-To: <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev> <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#discussion_r664130975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spim/default.nix b/pkgs/applications/virtualization/spim/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  # Remove build artifacts from the repo
> +  preConfigure = ''
> +    rm parser_yacc.h
> +    rm parser_yacc.cpp
> +    rm scanner_lex.cpp
> +
> +    rm help/qtspim.qhc

```suggestion
    rm parser_yacc.h parser_yacc.cpp scanner_lex.cpp help/qtspim.qhc
```
