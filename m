From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6-14
Date: Tue, 29 Dec 2020 02:14:59 +0000
Message-ID: <77866.rc549543572@nixpkgs.nixlore.dev>
In-Reply-To: <77866.patch.a23dd5062040@nixpkgs.nixlore.dev>
References: <77866@nixpkgs.nixlore.dev> <77866.patch.a23dd5062040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77866#discussion_r549543572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hfsutils/default.nix b/pkgs/tools/filesystems/hfsutils/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postPatch = ''
> +    touch .stamp/*
> +
> +    substituteInPlace Makefile.in \
> +      --replace '"$(BINDEST)/."' \
> +                '-Dt "$(BINDEST)"' \
> +      --replace '"$(MANDEST)' \
> +                '-DT "$(MANDEST)'

```suggestion
      --replace '"$(BINDEST)/."' '-Dt "$(BINDEST)"' \
      --replace '"$(MANDEST)' '-DT "$(MANDEST)'
```
