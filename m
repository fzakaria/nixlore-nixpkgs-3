From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 18:20:52 +0000
Message-ID: <600960.rc4918022378@nixpkgs.nixlore.dev>
In-Reply-To: <600960.patch.77306c1c5248@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.patch.77306c1c5248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4918022378
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214182052.sfV4lW8zW7PzplsrOJlMu5mCshEldL29LvhP5-9zcGw@z>

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -4,7 +4,7 @@
>    buildGoModule,
>    stdenvNoCC,
>    nodejs,
> -  pnpm_11,
> +  pnpm,

```suggestion
  pnpm_12,
```

Then for a cleaner diff, define `let … in` on module:

```
let
  pnpm = pnpm_12;
in
```
