From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Fri, 11 Dec 2026 23:35:58 +0000
Message-ID: <513364.rc4895329520@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r4895329520
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211233558.kHY5w0Cl48jMFkbIqnZRysrJb0VUzX6JjzfDZIFLaSY@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,397 @@
> [...]
> +    "--with-tkConfig=${tk}/lib/tkConfig.sh"
> +  ]
> +  ++ lib.optional (!enableGtk2) "--disable-gtk2"
> +  ++ lib.optional enableUspace "--with-realtime=uspace";
> +
> +  __structuredAttrs = true;
> +  hardeningDisable = [ "all" ];
> +  enableParalellBuilding = true;

```suggestion
  enableParallelBuilding = true;
```
