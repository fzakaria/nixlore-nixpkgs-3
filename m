From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] next: Fix #74258
Date: Tue, 26 Nov 2019 15:44:10 +0000
Message-ID: <74265.rc350819703@nixpkgs.nixlore.dev>
In-Reply-To: <74265.patch.417d6354c8d6@nixpkgs.nixlore.dev>
References: <74265@nixpkgs.nixlore.dev> <74265.patch.417d6354c8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74265#discussion_r350819703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix b/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix
> @@ -1,20 +1,43 @@
> [...]
>    ];
> +
> +  makeFlags = [
> +    "gtk-webkit"
> +    "PREFIX=${placeholder "out"}"
> +  ];
> +
> +  installTargets = "install-gtk-webkit";

Structured attrs:

```suggestion
  installTargets = [ "install-gtk-webkit" ];
```
