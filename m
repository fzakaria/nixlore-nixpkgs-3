From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fondo, notes-up: init
Date: Fri, 22 Feb 2019 22:58:41 +0000
Message-ID: <56172.rc259538186@nixpkgs.nixlore.dev>
In-Reply-To: <56172.rc259468367@nixpkgs.nixlore.dev>
References: <56172@nixpkgs.nixlore.dev> <56172.rc259468367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56172#discussion_r259538186
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes-up/default.nix b/pkgs/applications/office/notes-up/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  # Whether to build with contractor support (Pantheon specific)
> +  cmakeFlags = if withPantheon then null else [ "-Dnoele=yes" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Markdown notes editor and manager designed for elementary OS"
> +    + stdenv.lib.optionalString withPantheon "- built with Contractor support";

I do not see why it should not. But maybe add a space:

```suggestion
    + stdenv.lib.optionalString withPantheon " – built with Contractor support";
```
