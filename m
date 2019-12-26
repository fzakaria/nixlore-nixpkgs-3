From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoModule: support impure modules
Date: Thu, 26 Dec 2019 23:52:59 +0000
Message-ID: <76532.rc361551205@nixpkgs.nixlore.dev>
In-Reply-To: <76532.patch.bde4510999bf@nixpkgs.nixlore.dev>
References: <76532@nixpkgs.nixlore.dev> <76532.patch.bde4510999bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76532#discussion_r361551205
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -66,6 +66,16 @@ pet = buildGoModule rec {
> [...]
> +
> +  <para>
> +    <varname>modSha256</varname> can also take <varname>null</varname> as an input.
> +
> +    When `null` is used as a value, the derivation won't be a
> +    fixed-output derivation but disable the build sandbox instead. This can be useful outside
> +    of nixpkgs where re-generating the modSha256 on each mod.sum changes is cumbersome,
> +    but will fail to build by Hydra, as builds with a disabled sanboxe are discouraged.

```suggestion
    but will fail to build by Hydra, as builds with a disabled sandbox are discouraged.
```
