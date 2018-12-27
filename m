From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 27 Dec 2018 14:59:13 +0000
Message-ID: <44086.rc244168373@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244168373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/withConfig.nix b/pkgs/applications/office/paperless/withConfig.nix
> @@ -0,0 +1,58 @@
> [...]
> +      mkdir -p "$PAPERLESS_CONSUMPTION_DIR" \
> +               "$PAPERLESS_MEDIADIR" \
> +               "$PAPERLESS_STATICDIR" \
> +               "$PAPERLESS_DBDIR"
> +    ''}
> +  '';
> +
> +  runPaperless = writeScript "paperless" ''

```suggestion
  runPaperless = writeBash "paperless" ''
```
The shebang will then no longer be needed. See `pkgs/build-support/writers/default.nix`.
