From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Improve meta.position accuracy
Date: Sat, 28 Nov 2026 13:40:51 +0000
Message-ID: <594068.rc4727235678@nixpkgs.nixlore.dev>
In-Reply-To: <594068.patch.ff001b7dbf2a@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.patch.ff001b7dbf2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4727235678
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128134051.uEhXotxXgIdgS7aDgbGolcjiwuBopRbvTdwY6AO3tWg@z>

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -281,6 +286,7 @@ let
>      runCommand name
>        {
>          __structuredAttrs = true;
> +        pos = builtins.unsafeGetAttrPos "shortdesc" args;

What if the caller doesn't provide `shortdesc`?
```suggestion
        pos = builtins.unsafeGetAttrPos "pname" args;
```
