From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Tue, 29 Oct 2019 00:52:39 +0000
Message-ID: <72057.rc339854376@nixpkgs.nixlore.dev>
In-Reply-To: <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r339854376
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  mesonFlags = [
> +    "-Drootprefix=${placeholder "out"}"
> +    "-Dsysconfdir=${placeholder "out"}/etc"
> +  ];
> +
> +  meta = {
> +    homepage = https://github.com/elogind/elogind/releases;

Technically the homepage is the repo with the readme rendered.
```suggestion
    homepage = https://github.com/elogind/elogind;
```
